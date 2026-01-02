#include "ramModel.h"

RAMModel::RAMModel(QObject *parent): QObject(parent), ramCopy(0), ramLatency(0), ramRead(0), ramWrite(0) {
}

PROPERTY_IMPLEMENTATION(RAMModel, ramRead, float)
PROPERTY_IMPLEMENTATION(RAMModel, ramWrite, float)
PROPERTY_IMPLEMENTATION(RAMModel, ramCopy, float)
PROPERTY_IMPLEMENTATION(RAMModel, ramLatency, float)
