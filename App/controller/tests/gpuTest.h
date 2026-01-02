#ifndef BENCHMARK_GPUTEST_H
#define BENCHMARK_GPUTEST_H

#include "basetest.h"
#include <QDebug>
#include <QElapsedTimer>
#include <QOffscreenSurface>
#include <QOpenGLExtraFunctions>
#include <GLES3/gl31.h>

class GPUTest : public BaseTest {
    Q_OBJECT

public:
    QVariantMap startTest() override {
        emit startSignal();
        return {};
    }

    void stopTest() override {
        emit stopSignal();
    }
    QOffscreenSurface surface;
    GPUTest(QObject *parent = nullptr): BaseTest{parent} {
        surface.create();
    }



    QOpenGLExtraFunctions *createContext() {


        QOpenGLContext context;
        context.create();
        context.makeCurrent(&surface);

        QOpenGLExtraFunctions *f = context.extraFunctions();
        return f;
    }

    float fp32Test() {


        QOpenGLContext context;
        context.create();
        context.makeCurrent(&surface);

        QOpenGLExtraFunctions *f = context.extraFunctions();

        float fp32_flops = runShader(fp32ShaderSource, FLOPS_PER_THREAD, f);
        float fp32_tflofs = fp32_flops / 1e12;
        qDebug() << "FP32 TFLOPS:" << fp32_tflofs;

        return fp32_tflofs;
    }

    float pixelRateTest() {


        QOpenGLContext context;
        context.create();
        context.makeCurrent(&surface);

        QOpenGLExtraFunctions *f = context.extraFunctions();
        double pixelRate = measurePixelRate(f);
        float GPixelRate = pixelRate / 1e9;
        qDebug() << "Pixel rate:" << GPixelRate << "GPixel/s";
        return GPixelRate;
    }

    float textureRateTest() {


        QOpenGLContext context;
        context.create();
        context.makeCurrent(&surface);

        QOpenGLExtraFunctions *f = context.extraFunctions();
        double texRate = measureTextureRate(f);
        float GTexelRate = texRate / 1e9;
        qDebug() << "Texture Rate:" << GTexelRate << "GTexel/s";
        return GTexelRate;
    }

private:
    static constexpr int NUM_WORKGROUPS = 64;
    static constexpr int WORKGROUP_SIZE = 256;
    static constexpr long int FLOPS_PER_THREAD = 10 * 100000; // 20 FLOPs * 1M iterations

    const char *fp32ShaderSource = R"(#version 310 es
        layout(local_size_x = 256) in;
        layout(std430, binding = 0) buffer Result {
        float result[];
        };

        void main() {
        uint uid = gl_GlobalInvocationID.x;
        int iid = int(uid);

        float a = float(iid % 97) * 0.0001 + 1.001;
        float b = float(iid % 33) * 0.0002 + 2.001;
        float c = 0.0;

        for (int i = 0; i < 100000; ++i) {
            c += a * b;
            c = c * 0.999 + a * b;
            c += b * 1.001;
            c *= 0.998;
            c = a * b + c;
        }

        result[uid] = c;
        }
    )";

    float runShader(const char *src, long int flopsPerThread, QOpenGLExtraFunctions *f) {
        GLuint shader = f->glCreateShader(GL_COMPUTE_SHADER);
        f->glShaderSource(shader, 1, &src, nullptr);
        f->glCompileShader(shader);

        GLint compiled = 0;
        f->glGetShaderiv(shader, GL_COMPILE_STATUS, &compiled);
        if (!compiled) {
            char log[1024];
            f->glGetShaderInfoLog(shader, sizeof(log), nullptr, log);
            qWarning() << "Shader compile error:\n" << log;
            return 0;
        }

        GLuint program = f->glCreateProgram();
        f->glAttachShader(program, shader);
        f->glLinkProgram(program);

        GLint linked = 0;
        f->glGetProgramiv(program, GL_LINK_STATUS, &linked);
        if (!linked) {
            char log[1024];
            f->glGetProgramInfoLog(program, sizeof(log), nullptr, log);
            qWarning() << "Program link error:\n" << log;
            return 0;
        }

        GLuint ssbo;
        int totalThreads = NUM_WORKGROUPS * WORKGROUP_SIZE;
        f->glGenBuffers(1, &ssbo);
        f->glBindBufferBase(GL_SHADER_STORAGE_BUFFER, 0, ssbo);
        f->glBufferData(GL_SHADER_STORAGE_BUFFER, totalThreads * sizeof(float), nullptr, GL_DYNAMIC_COPY);

        f->glUseProgram(program);

        QElapsedTimer timer;
        timer.start();

        f->glDispatchCompute(NUM_WORKGROUPS, 1, 1);
        f->glMemoryBarrier(GL_SHADER_STORAGE_BARRIER_BIT); // Обеспечивает завершение записи
        f->glFinish();

        qint64 ns = timer.nsecsElapsed();

        // Очистка
        f->glUseProgram(0);
        f->glDeleteBuffers(1, &ssbo);
        f->glDeleteProgram(program);
        f->glDeleteShader(shader);

        double totalFLOPs = static_cast<double>(totalThreads) * flopsPerThread;
        return totalFLOPs / (ns / 1e9); // GFLOPS
    }

    double measurePixelRate(QOpenGLExtraFunctions *f) {
        const int width = 1920 * 4;
        const int height = 1080 * 4;
        const int frameCount = 250;

        GLuint fbo, texture, vao, vbo, program;

        // Simple passthrough vertex & fragment shaders
        const char *vertexShaderSrc = R"(
            #version 300 es
            layout(location = 0) in vec2 pos;
            void main() {
                gl_Position = vec4(pos, 0.0, 1.0);
            }
        )";

        const char *fragmentShaderSrc = R"(
            #version 300 es
            precision mediump float;
            out vec4 fragColor;
            void main() {
                fragColor = vec4(1.0, 0.5, 1.0, 1.0); // Red
            }
        )";

        // Compile shaders and link program
        auto compileShader = [&](GLenum type, const char *src) -> GLuint {
            GLuint shader = f->glCreateShader(type);
            f->glShaderSource(shader, 1, &src, nullptr);
            f->glCompileShader(shader);
            return shader;
        };

        GLuint vs = compileShader(GL_VERTEX_SHADER, vertexShaderSrc);
        GLuint fs = compileShader(GL_FRAGMENT_SHADER, fragmentShaderSrc);
        program = f->glCreateProgram();
        f->glAttachShader(program, vs);
        f->glAttachShader(program, fs);
        f->glLinkProgram(program);

        f->glGenFramebuffers(1, &fbo);
        f->glBindFramebuffer(GL_FRAMEBUFFER, fbo);

        f->glGenTextures(1, &texture);
        f->glBindTexture(GL_TEXTURE_2D, texture);
        f->glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height, 0, GL_RGBA, GL_UNSIGNED_BYTE, nullptr);
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);

        f->glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, texture, 0);

        f->glViewport(0, 0, width, height);
        f->glUseProgram(program);

        // Fullscreen quad
        float quad[] = {
            -1.0f, -1.0f,
            1.0f, -1.0f,
            -1.0f, 1.0f,
            1.0f, 1.0f
        };
        f->glGenVertexArrays(1, &vao);
        f->glBindVertexArray(vao);

        f->glGenBuffers(1, &vbo);
        f->glBindBuffer(GL_ARRAY_BUFFER, vbo);
        f->glBufferData(GL_ARRAY_BUFFER, sizeof(quad), quad, GL_STATIC_DRAW);
        f->glEnableVertexAttribArray(0);
        f->glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 0, nullptr);

        QElapsedTimer timer;
        timer.start();

        for (int i = 0; i < frameCount; ++i) {
            f->glClear(GL_COLOR_BUFFER_BIT);
            f->glDrawArrays(GL_TRIANGLE_STRIP, 0, 4);
            f->glFinish();
        }

        qint64 elapsedNs = timer.nsecsElapsed();
        double elapsedSec = elapsedNs / 1e9;

        long long totalPixels = static_cast<long long>(width) * height * frameCount;
        double pixelsPerSec = totalPixels / elapsedSec;

        // Cleanup
        f->glDeleteFramebuffers(1, &fbo);
        f->glDeleteTextures(1, &texture);
        f->glDeleteProgram(program);
        f->glDeleteShader(vs);
        f->glDeleteShader(fs);
        f->glDeleteBuffers(1, &vbo);
        f->glDeleteVertexArrays(1, &vao);

        return pixelsPerSec;
    }

    double measureTextureRate(QOpenGLExtraFunctions *f) {
        const int width = 1024;
        const int height = 1024;
        const int frameCount = 100;
        const int fetchesPerPixel = 100;

        GLuint fbo, texColor, texSource, vao, vbo, program;

        const char *vertexShaderSrc = R"(
        #version 300 es
        layout(location = 0) in vec2 pos;
        out vec2 texCoord;
        void main() {
            texCoord = pos * 0.5 + 0.5;
            gl_Position = vec4(pos, 0.0, 1.0);
        }
    )";

        const char *fragmentShaderSrc = R"(
        #version 300 es
        precision mediump float;
        in vec2 texCoord;
        out vec4 fragColor;
        uniform sampler2D tex;

        void main() {
            vec4 sum = vec4(0.0);
            vec2 tc = texCoord;

            // 100 texture fetches
            for (int i = 0; i < 100; ++i) {
                sum += texture(tex, tc);
                tc.x += 0.0001;
            }

            fragColor = sum / 100.0;
        }
    )";

        auto compileShader = [&](GLenum type, const char *src) -> GLuint {
            GLuint shader = f->glCreateShader(type);
            f->glShaderSource(shader, 1, &src, nullptr);
            f->glCompileShader(shader);
            return shader;
        };

        GLuint vs = compileShader(GL_VERTEX_SHADER, vertexShaderSrc);
        GLuint fs = compileShader(GL_FRAGMENT_SHADER, fragmentShaderSrc);
        program = f->glCreateProgram();
        f->glAttachShader(program, vs);
        f->glAttachShader(program, fs);
        f->glLinkProgram(program);

        // Create framebuffer and output texture
        f->glGenFramebuffers(1, &fbo);
        f->glBindFramebuffer(GL_FRAMEBUFFER, fbo);
        f->glGenTextures(1, &texColor);
        f->glBindTexture(GL_TEXTURE_2D, texColor);
        f->glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height, 0, GL_RGBA, GL_UNSIGNED_BYTE, nullptr);
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        f->glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, texColor, 0);

        // Create source texture
        f->glGenTextures(1, &texSource);
        f->glBindTexture(GL_TEXTURE_2D, texSource);
        std::vector<unsigned char> texData(width * height * 4, 255);
        f->glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height, 0, GL_RGBA, GL_UNSIGNED_BYTE, texData.data());
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        f->glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);

        // Set viewport
        f->glViewport(0, 0, width, height);
        f->glUseProgram(program);

        GLint texLoc = f->glGetUniformLocation(program, "tex");
        f->glUniform1i(texLoc, 0);
        f->glActiveTexture(GL_TEXTURE0);
        f->glBindTexture(GL_TEXTURE_2D, texSource);

        // Fullscreen quad
        float quad[] = {
            -1.0f, -1.0f,
            1.0f, -1.0f,
            -1.0f, 1.0f,
            1.0f, 1.0f
        };
        f->glGenVertexArrays(1, &vao);
        f->glBindVertexArray(vao);

        f->glGenBuffers(1, &vbo);
        f->glBindBuffer(GL_ARRAY_BUFFER, vbo);
        f->glBufferData(GL_ARRAY_BUFFER, sizeof(quad), quad, GL_STATIC_DRAW);
        f->glEnableVertexAttribArray(0);
        f->glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 0, nullptr);

        // Benchmark loop
        QElapsedTimer timer;
        timer.start();

        for (int i = 0; i < frameCount; ++i) {
            f->glClear(GL_COLOR_BUFFER_BIT);
            f->glDrawArrays(GL_TRIANGLE_STRIP, 0, 4);
            f->glFinish();
        }

        qint64 elapsedNs = timer.nsecsElapsed();
        double seconds = elapsedNs / 1e9;

        // Cleanup
        f->glDeleteFramebuffers(1, &fbo);
        f->glDeleteTextures(1, &texColor);
        f->glDeleteTextures(1, &texSource);
        f->glDeleteProgram(program);
        f->glDeleteShader(vs);
        f->glDeleteShader(fs);
        f->glDeleteBuffers(1, &vbo);
        f->glDeleteVertexArrays(1, &vao);

        // Compute total fetches
        long long totalFetches = static_cast<long long>(width) * height * frameCount * fetchesPerPixel;
        double fetchesPerSec = totalFetches / seconds;

        return fetchesPerSec;
    }
};

#endif // BENCHMARK_GPUTEST_H
