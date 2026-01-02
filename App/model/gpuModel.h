#ifndef GPUMODEL_H
#define GPUMODEL_H
#include <QObject>

#include "../macros.h"


class GPUModel : public QObject {
    Q_OBJECT

public:
    explicit GPUModel(QObject *parent = nullptr);

    PROPERTY_DEFINITION(gpuFP32Sec, float)

    PROPERTY_DEFINITION(gpuPixRateSec, float)

    PROPERTY_DEFINITION(gpuTexRateSec, float)
};


#endif //GPUMODEL_H
