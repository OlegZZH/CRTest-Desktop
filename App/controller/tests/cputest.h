#ifndef CPUTEST_H
#define CPUTEST_H

#include "basetest.h"
#include <QObject>
#include <QTimer>
#include <QtConcurrent>

class CPUTest : public BaseTest {
    Q_OBJECT

public:
    explicit CPUTest(QObject *parent = nullptr);

    QVariantMap startTest() override;

    void setThreadCount(int threadCount);

    void stopTest() override;

    void startHandler();

    void stopHandler();

    void startInfinityTest();

    QTimer timer;


signals:
    void performanceUpdated(double opsPerSecond);

    void startInfinitySignal();

private:
    void runWorker(int threadIndex);

    void onTimerTick();

    QVector<QAtomicInteger<quint64> > opsCounters;

    QTimer resultTimer;
    int threadCount;
    QVector<QFuture<void> > workerFutures;

    void startInfinityHandler();
};

#endif // CPUTEST_H
