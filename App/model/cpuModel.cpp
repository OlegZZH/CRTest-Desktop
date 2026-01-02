#include "cpuModel.h"

#include <QThread>

CPUModel::CPUModel(QObject *parent): QObject(parent), maxCpuThread(QThread::idealThreadCount()),
                                     usedCpuThread(maxCpuThread) {
}

PROPERTY_IMPLEMENTATION(CPUModel, cpuOpsSec, float)
PROPERTY_IMPLEMENTATION(CPUModel, maxCpuThread, int)
PROPERTY_IMPLEMENTATION(CPUModel, usedCpuThread, int)
