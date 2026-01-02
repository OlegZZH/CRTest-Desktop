#pragma once
#include "controller.h"
#include "taskResult.h"


class AsyncDecorator : public Controller {
    Q_OBJECT
    QML_ELEMENT
public:
    AsyncDecorator(Model *model = nullptr) : Controller(model) {}

public slots:
    TaskResult *startCPUTest() {
        auto result = new TaskResult();
        auto future = QtConcurrent::run([this, result]() {
            Controller::startCPUTest();
            result->set_status(true);
        });
        return result;
    }

    TaskResult *startGPUSyntheticTest() {
        auto result = new TaskResult();
        auto future = QtConcurrent::run([this, result]() {
            Controller::startGPUSyntheticTest();
            result->set_status(true);
        });
        return result;
    }

    TaskResult *startRAMTest() {
        auto result = new TaskResult();
        auto future = QtConcurrent::run([this, result]() {
            Controller::startRAMTest();
            result->set_status(true);
        });
        return result;
    }

    TaskResult *startDISKTest() {
        auto result = new TaskResult();
        auto future = QtConcurrent::run([this, result]() {
            Controller::startDISKTest();
            result->set_status(true);
        });
        return result;
    }


};

