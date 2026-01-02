#include "cputest.h"

CPUTest::CPUTest(QObject *parent) : BaseTest{parent} {
    threadCount = QThread::idealThreadCount();
    opsCounters.resize(threadCount);
    connect(&resultTimer, &QTimer::timeout, this, &CPUTest::onTimerTick);
    resultTimer.setInterval(1000);
    connect(this, &CPUTest::startSignal, this, &CPUTest::startHandler);
    connect(this, &CPUTest::stopSignal, this, &CPUTest::stopHandler);
    connect(this, &CPUTest::startInfinitySignal, this, &CPUTest::startInfinityHandler);
    connect(&timer, &QTimer::timeout, this, &CPUTest::stopSignal);
    timer.setInterval(30000);
    timer.setSingleShot(true);
}

QVariantMap CPUTest::startTest() {
    emit startSignal();
    return {};
}

void CPUTest::setThreadCount(int threadCount) {
    this->threadCount = threadCount;
    opsCounters.resize(threadCount);
}

void CPUTest::startHandler() {
    startInfinityHandler();
    timer.start();
}

void CPUTest::startInfinityTest() {
    emit startInfinitySignal();
}

void CPUTest::startInfinityHandler() {
    if (running.loadRelaxed())
        return;

    running.storeRelaxed(true);

    for (int i = 0; i < threadCount; ++i) {
        opsCounters[i].storeRelaxed(0);
        workerFutures.append(QtConcurrent::run([this, i]() {
            runWorker(i);
        }));
    }

    resultTimer.start();
}

void CPUTest::runWorker(int threadIndex) {
    float a = 1.1, b = 1.2, c = 1.3;
    float localOps = 0;
    volatile float sink;

    while (running.loadRelaxed()) {
        a = a + b;
        b = b * c;
        c = c + a;

        localOps += 4;
        if (localOps >= 1000000) {
            opsCounters[threadIndex].fetchAndAddRelaxed(localOps);
            localOps = 0;
            sink = c;
        }
    }

    opsCounters[threadIndex].fetchAndAddRelaxed(localOps);
}

void CPUTest::stopTest() {
    emit stopSignal();
}

void CPUTest::stopHandler() {
    running.storeRelaxed(false);
    resultTimer.stop();

    for (auto &future: workerFutures) {
        future.waitForFinished();
    }

    workerFutures.clear();
}

void CPUTest::onTimerTick() {
    quint64 totalOps = 0;
    for (auto &counter: opsCounters) {
        totalOps += counter.fetchAndStoreRelaxed(0);
    }

    double opsPerSecond = static_cast<double>(totalOps);
    emit performanceUpdated(opsPerSecond);
}
