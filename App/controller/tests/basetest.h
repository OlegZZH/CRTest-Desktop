#ifndef BASETEST_H
#define BASETEST_H

#include <QObject>
#include <QThread>
#include <QVariant>

class BaseTest : public QObject {
    Q_OBJECT

public:
    QAtomicInteger<bool> running = false;

    explicit BaseTest(QObject *parent = nullptr) : QObject{parent} {
    };

    virtual QVariantMap startTest() { return {}; };

    virtual void stopTest() {
    };

    [[nodiscard]] bool isRunning() const {
        return running.loadRelaxed();
    };
signals:
    void startSignal();

    void stopSignal();
};

#endif // BASETEST_H
