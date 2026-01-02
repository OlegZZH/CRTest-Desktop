#ifndef CONTROLLER_H
#define CONTROLLER_H
#include <QObject>
#include <qqmlintegration.h>


#include "App/model/model.h"
#include "tests/cputest.h"
#include "tests/DISKTest.h"
#include "tests/gpuTest.h"
#include "tests/RAMTest.h"


class Controller : public QObject {
    Q_OBJECT

public:
    explicit Controller(Model *model = nullptr,QObject *parent = nullptr);

public slots:
    void setModel(Model *model);
    void startCPUTest();

    void changeCpuThread(int value);

    void startInfinityCPUTest();

    QString readCpuTemp();

    void stopCPUTest();

    void startGPUSyntheticTest();

    void startRAMTest();

    void startDISKTest();

signals:
    void cpuTestFinished();

    void messageSignal(QString message);

protected:
    Model *model;
    CPUTest *cpuTest;
    GPUTest *gpuTest;
    RAMTest *ramTest;
    DISKTest *diskTest;
};

#endif // CONTROLLER_H
