#ifndef CPUMODEL_H
#define CPUMODEL_H
#include <QObject>

#include "../macros.h"


class CPUModel : public QObject {
    Q_OBJECT

public:
    explicit CPUModel(QObject *parent = nullptr);

    PROPERTY_DEFINITION(cpuOpsSec, float)

    PROPERTY_DEFINITION(maxCpuThread, int)

    PROPERTY_DEFINITION(usedCpuThread, int)
};


#endif //CPUMODEL_H
