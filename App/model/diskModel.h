#ifndef DISKMODEL_H
#define DISKMODEL_H
#include <QObject>

#include "../macros.h"


class DiskModel : public QObject {
    Q_OBJECT

public:
    explicit DiskModel(QObject *parent = nullptr);

    PROPERTY_DEFINITION(diskSeq1mq8t1Write, float)

    PROPERTY_DEFINITION(diskSeq1mq8t8Write, float)

    PROPERTY_DEFINITION(diskRnd4kq32t1Write, float)

    PROPERTY_DEFINITION(diskRnd4kq1t1Write, float)

    PROPERTY_DEFINITION(diskSeq1mq8t1Read, float)

    PROPERTY_DEFINITION(diskSeq1mq8t8Read, float)

    PROPERTY_DEFINITION(diskRnd4kq32t1Read, float)

    PROPERTY_DEFINITION(diskRnd4kq1t1Read, float)
};


#endif //DISKMODEL_H
