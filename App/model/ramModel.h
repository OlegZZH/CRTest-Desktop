#ifndef RAMMODEL_H
#define RAMMODEL_H
#include <QObject>

#include "../macros.h"


class RAMModel : public QObject {
    Q_OBJECT

public:
    explicit RAMModel(QObject *parent = nullptr);

    PROPERTY_DEFINITION(ramRead, float)

    PROPERTY_DEFINITION(ramWrite, float)

    PROPERTY_DEFINITION(ramCopy, float)

    PROPERTY_DEFINITION(ramLatency, float)
};


#endif //RAMMODEL_H
