#include "gpuModel.h"

GPUModel::GPUModel(QObject *parent): QObject(parent), gpuFP32Sec(0), gpuPixRateSec(0),
                                     gpuTexRateSec(0) {
}

PROPERTY_IMPLEMENTATION(GPUModel, gpuFP32Sec, float)
PROPERTY_IMPLEMENTATION(GPUModel, gpuPixRateSec, float)
PROPERTY_IMPLEMENTATION(GPUModel, gpuTexRateSec, float)
