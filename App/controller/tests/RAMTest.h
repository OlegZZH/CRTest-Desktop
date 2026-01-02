//
// Created by oleg on 03.07.2025.
//

#ifndef BENCHMARK_RAMTEST_H
#define BENCHMARK_RAMTEST_H
#include <chrono>
#include "basetest.h"

const int THREAD_COUNT = std::thread::hardware_concurrency();
const size_t BUFFER_SIZE = 32 * 1024 * 128;
const int REPEAT = 8;

class RAMTest : public BaseTest {
public:
    double read() {
        double readGBs = runParallelTest(measureReadThread, BUFFER_SIZE);
        qDebug() << "Read Bandwidth:  " << readGBs << " GB/s";
        return readGBs;
    }

    double write() {
        double writeGBs = runParallelTest(measureWriteThread, BUFFER_SIZE);
        qDebug() << "Write Bandwidth: " << writeGBs << " GB/s";
        return writeGBs;
    }

    double copy() {
        double copyGBs = runParallelTestCopy(measureCopyThread, BUFFER_SIZE);
        qDebug() << "Copy Bandwidth:  " << copyGBs << " GB/s";
        return copyGBs;
    }

    double latency() {
        double latencyNs = measureLatency(1024 * 1024 * 1024);
        qDebug() << "Latency:         " << latencyNs << " ns\n";
        return latencyNs;
    }

    QVariantMap startTest() override {
        emit startSignal();
        return {};
    }

    void stopTest() override {
        emit stopSignal();
    }

private:
    static double measureReadThread(uint8_t *buffer, size_t size) {
        volatile uint8_t temp;
        for (int r = 0; r < REPEAT; ++r) {
            for (size_t i = 0; i < size; i += 64) {
                temp = buffer[i];
            }
        }
        return 0.0; // Не нужен результат
    }

    static double measureWriteThread(uint8_t *buffer, size_t size) {
        for (int r = 0; r < REPEAT; ++r) {
            for (size_t i = 0; i < size; i += 64) {
                buffer[i] = i & 0xFF;
            }
        }
        return 0.0;
    }

    static double measureCopyThread(uint8_t *dst, uint8_t *src, size_t size) {
        for (int r = 0; r < REPEAT; ++r) {
            std::memcpy(dst, src, size);
        }
        return 0.0;
    }

    template<typename Func>
    double runParallelTest(Func func, size_t bufferSize) {
        std::vector<std::vector<uint8_t> > buffers(THREAD_COUNT);
        for (auto &b: buffers)
            b.resize(bufferSize);

        auto start = std::chrono::high_resolution_clock::now();

        QList<QFuture<double> > futures;

        for (int i = 0; i < THREAD_COUNT; ++i) {
            futures.append(QtConcurrent::run(func, buffers[i].data(), bufferSize));
        }

        for (auto &f: futures) f.waitForFinished();

        auto end = std::chrono::high_resolution_clock::now();
        std::chrono::duration<double> elapsed = end - start;

        double totalSize = double(REPEAT) * bufferSize * THREAD_COUNT;
        return totalSize / (elapsed.count() * 1e9); // GB/s
    }

    template<typename Func>
    double runParallelTestCopy(Func func, size_t bufferSize) {
        std::vector<std::vector<uint8_t> > srcBuffers(THREAD_COUNT);
        std::vector<std::vector<uint8_t> > dstBuffers(THREAD_COUNT);

        for (int i = 0; i < THREAD_COUNT; ++i) {
            srcBuffers[i].resize(bufferSize, 0xAA);
            dstBuffers[i].resize(bufferSize);
        }

        QList<QFuture<double> > futures;
        auto start = std::chrono::high_resolution_clock::now();

        for (int i = 0; i < THREAD_COUNT; ++i) {
            futures.append(QtConcurrent::run(func,
                                             dstBuffers[i].data(),
                                             srcBuffers[i].data(),
                                             bufferSize));
        }

        for (auto &f: futures) f.waitForFinished();

        auto end = std::chrono::high_resolution_clock::now();
        std::chrono::duration<double> elapsed = end - start;

        double totalSize = double(REPEAT) * bufferSize * THREAD_COUNT;
        return totalSize / (elapsed.count() * 1e9); // GB/s
    }

    double measureLatency(size_t bufferSize, int stride = 4096, int steps = 1000) {
        size_t elementCount = bufferSize / stride;
        std::vector<size_t> buffer(elementCount);

        std::vector<size_t> indices(elementCount);
        for (size_t i = 0; i < elementCount; ++i)
            indices[i] = i;

        std::mt19937 rng(42);
        std::shuffle(indices.begin(), indices.end(), rng);

        for (size_t i = 0; i < elementCount - 1; ++i)
            buffer[indices[i]] = indices[i + 1];
        buffer[indices[elementCount - 1]] = indices[0]; // кольцо

        size_t index = indices[0];
        auto start = std::chrono::high_resolution_clock::now();

        for (int i = 0; i < steps; ++i)
            index = buffer[index];

        auto end = std::chrono::high_resolution_clock::now();

        // Защита от оптимизации
        volatile size_t sink = index;

        std::chrono::duration<double> elapsed = end - start;
        double latency_ns = (elapsed.count() / steps) * 1e9; // ns per access
        return latency_ns;
    }
};

#endif //BENCHMARK_RAMTEST_H
