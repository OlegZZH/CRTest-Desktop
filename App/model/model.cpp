#include "model.h"


Model::Model(QObject *parent) : QObject(parent),
currentTest(nullptr), cpuModel(new CPUModel), gpuModel(new GPUModel),
                                ramModel(new RAMModel), diskModel(new DiskModel)
{
}

PROPERTY_IMPLEMENTATION(Model, cpuModel, CPUModel*)
PROPERTY_IMPLEMENTATION(Model, gpuModel, GPUModel*)
PROPERTY_IMPLEMENTATION(Model, ramModel, RAMModel*)
PROPERTY_IMPLEMENTATION(Model, diskModel, DiskModel*)

PROPERTY_IMPLEMENTATION(Model, currentTest, BaseTest*)
