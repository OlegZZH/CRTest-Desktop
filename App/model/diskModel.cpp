#include "diskModel.h"

DiskModel::DiskModel(QObject *parent): QObject(parent), diskSeq1mq8t1Write(0), diskSeq1mq8t8Write(0),
                                       diskRnd4kq32t1Write(0),
                                       diskRnd4kq1t1Write(0), diskRnd4kq1t1Read(0), diskRnd4kq32t1Read(0),
                                       diskSeq1mq8t1Read(0), diskSeq1mq8t8Read(0) {
}

PROPERTY_IMPLEMENTATION(DiskModel, diskSeq1mq8t1Write, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskSeq1mq8t8Write, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskRnd4kq32t1Write, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskRnd4kq1t1Write, float)

PROPERTY_IMPLEMENTATION(DiskModel, diskSeq1mq8t1Read, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskSeq1mq8t8Read, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskRnd4kq32t1Read, float)
PROPERTY_IMPLEMENTATION(DiskModel, diskRnd4kq1t1Read, float)
