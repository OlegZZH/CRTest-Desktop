#ifndef BENCHMARK_MODEL_H
#define BENCHMARK_MODEL_H
#include <QObject>


#include "cpuModel.h"
#include "diskModel.h"
#include "gpuModel.h"
#include "App/macros.h"
#include "ramModel.h"
#include "App/controller/tests/basetest.h"
#include <QtQmlIntegration/qqmlintegration.h>

class Model : public QObject {
    Q_OBJECT
    QML_ELEMENT
public:
    explicit Model(QObject *parent = nullptr);

    PROPERTY_DEFINITION(cpuModel, CPUModel*)

    PROPERTY_DEFINITION(gpuModel, GPUModel*)

    PROPERTY_DEFINITION(ramModel, RAMModel*)

    PROPERTY_DEFINITION(diskModel, DiskModel*)


    PROPERTY_DEFINITION(currentTest, BaseTest*)
};


#endif //BENCHMARK_MODEL_H
