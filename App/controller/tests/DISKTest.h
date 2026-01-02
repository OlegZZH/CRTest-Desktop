//
// Created by oleg on 04.07.2025.
//

#ifndef DISKTEST_H
#define DISKTEST_H
#include <iostream>
#include <thread>
#include <vector>
#include <fcntl.h>
#include <unistd.h>
#include <cstring>
#include <chrono>
#include <random>
#include <sys/types.h>
#include <sys/stat.h>
#include <QDebug>


enum class Mode { READ, WRITE };

enum class AccessPattern { SEQ, RND };

enum class Threads { SINGLE, MULTI };

enum class QueueDepth { Q1, Q8, Q32 };

constexpr size_t SEQ_BLOCK = 1024 * 1024; // 1MB
constexpr size_t RND_BLOCK = 4 * 1024; // 4KB
constexpr size_t TOTAL_SIZE = 1024ull * 1024 * 128; // 128MB

class DISKTest : public BaseTest {
    Q_OBJECT
public:
    DISKTest(QObject *parent = nullptr): BaseTest{parent} {
        QString tempPath = QStandardPaths::writableLocation(QStandardPaths::TempLocation);
        FILE_NAME = (tempPath + "/disk_benchmark_testfile").toUtf8().constData();
    }

    QString FILE_NAME;

    QVariantMap startTest() override {
        emit startSignal();

        return {};
    };

    void stopTest() override {
        emit stopSignal();
    }

    void *alloc_aligned(size_t size, size_t alignment) {
        void *ptr = nullptr;
        if (posix_memalign(&ptr, alignment, size) != 0) {
            perror("posix_memalign");
            exit(1);
        }
        return ptr;
    }


    int open_file(Mode mode) {
        int flags = (mode == Mode::READ) ? O_RDONLY : (O_CREAT | O_RDWR);
        int fd = open(FILE_NAME.toUtf8(), flags | O_DIRECT, 0666);
        if (fd < 0) perror("open");
        return fd;
    }

    template<typename Func>
    double measure(Func &&op) {
        auto start = std::chrono::high_resolution_clock::now();
        op();
        auto end = std::chrono::high_resolution_clock::now();
        return std::chrono::duration<double>(end - start).count();
    }

    void create_test_file() {
        int fd = open_file(Mode::WRITE);
        void *buf = alloc_aligned(SEQ_BLOCK, SEQ_BLOCK);
        memset(buf, 0x55, SEQ_BLOCK);
        for (size_t offset = 0; offset < TOTAL_SIZE; offset += SEQ_BLOCK)
            pwrite(fd, buf, SEQ_BLOCK, offset);
        fsync(fd);
        free(buf);
        close(fd);
    }

    void delete_test_file() {
        if (unlink(FILE_NAME.toUtf8()) != 0) {
            perror("unlink");
        }
    }

    double benchmark(const char *label, Mode mode, AccessPattern pattern,
                     size_t block_size, size_t qdepth, size_t threads_num = 1) {
        int fd = open_file(mode);
        if (fd < 0) return 0;

        size_t total_ops = TOTAL_SIZE / block_size;
        size_t part_size = TOTAL_SIZE / threads_num;

        std::vector<std::thread> threads;
        double seconds = measure([&]() {
            for (size_t t = 0; t < threads_num; ++t) {
                threads.emplace_back(
                    [this, block_size, mode, t, pattern, part_size, qdepth, fd, total_ops, threads_num]() {
                        void *buf = alloc_aligned(block_size, block_size);
                        memset(buf, (mode == Mode::WRITE) ? 0xAB + t : 0x00, block_size);

                        if (pattern == AccessPattern::SEQ) {
                            for (size_t offset = 0; offset < part_size; offset += block_size * qdepth) {
                                for (size_t q = 0; q < qdepth; ++q) {
                                    size_t off = t * part_size + offset + q * block_size;
                                    if (off >= (t + 1) * part_size) break;
                                    if (mode == Mode::READ)
                                        pread(fd, buf, block_size, off);
                                    else
                                        pwrite(fd, buf, block_size, off);
                                }
                            }
                        } else {
                            std::mt19937_64 rng(123 + t);
                            std::uniform_int_distribution<size_t> dist(0, TOTAL_SIZE / block_size - 1);
                            for (size_t i = 0; i < total_ops / threads_num; i += qdepth) {
                                for (size_t q = 0; q < qdepth && (i + q) < total_ops / threads_num; ++q) {
                                    size_t off = dist(rng) * block_size;
                                    if (mode == Mode::READ)
                                        pread(fd, buf, block_size, off);
                                    else
                                        pwrite(fd, buf, block_size, off);
                                }
                            }
                        }

                        free(buf);
                    });
            }
            for (auto &th: threads) th.join();
            if (mode == Mode::WRITE) fsync(fd);
        });

        double mbps = TOTAL_SIZE / 1024.0 / 1024.0 / seconds;

        qDebug() << label << ": " << mbps << " MB/s";


        close(fd);
        // if (mode == Mode::WRITE) unlink(FILE_NAME);
        return mbps;
    }
};


#endif //DISKTEST_H
