#include "controller.h"


Controller::Controller(Model *model,QObject *parent ) : QObject(parent),model(model) {
    cpuTest = new CPUTest;
    connect(cpuTest, &CPUTest::performanceUpdated, this, [this](double opsSec) {
        qDebug() << opsSec << "ops/sec";
        this->model->cpuModel->set_cpuOpsSec(opsSec / 1000000000);
    });
    connect(cpuTest, &CPUTest::stopSignal, this, [this] { this->model->set_currentTest(nullptr); });
    connect(&cpuTest->timer, &QTimer::timeout, this, [this] { emit cpuTestFinished(); });
    gpuTest = new GPUTest;
    ramTest = new RAMTest;
    diskTest = new DISKTest;

}

void Controller::setModel(Model *model) {
    this->model = model;
}

QString Controller::readCpuTemp() {
    QFile file("/sys/class/thermal/thermal_zone0/temp");
    if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        QByteArray line = file.readLine().trimmed();
        file.close();
        bool ok;
        int temp = line.toInt(&ok);
        if (ok) {
            return QString::number(temp / 1000.0, 'f', 1) + "°C";
        }
    }
    return "N/A";
}

void Controller::startCPUTest() {
    qDebug() << "Start Test";
    model->set_currentTest(cpuTest);
    cpuTest->startTest();
}

void Controller::changeCpuThread(int value) {
    qDebug() << "Used cpu thread" << value;
    model->cpuModel->set_usedCpuThread(value);
    cpuTest->setThreadCount(value);
}

void Controller::startInfinityCPUTest() {
    qDebug() << "Start Infinity test";
    model->set_currentTest(cpuTest);
    cpuTest->startInfinityTest();
}

void Controller::stopCPUTest() {
    qDebug() << "Stop Test";
    cpuTest->stopTest();
}

void Controller::startGPUSyntheticTest() {
    qDebug() << "Start GPU Synthetic test";
    gpuTest->startTest();
    model->set_currentTest(gpuTest);
    model->gpuModel->set_gpuPixRateSec(gpuTest->pixelRateTest());
    model->gpuModel->set_gpuTexRateSec(gpuTest->textureRateTest());
    model->gpuModel->set_gpuFP32Sec(gpuTest->fp32Test());
    gpuTest->stopTest();
    model->set_currentTest(nullptr);
}

void Controller::startRAMTest() {
    qDebug() << "Start RAM test";
    ramTest->startTest();
    model->set_currentTest(ramTest);
    model->ramModel->set_ramWrite(ramTest->write());
    model->ramModel->set_ramRead(ramTest->read());
    model->ramModel->set_ramCopy(ramTest->copy());
    model->ramModel->set_ramLatency(ramTest->latency());
    ramTest->stopTest();
    model->set_currentTest(nullptr);
}

void Controller::startDISKTest() {
    qDebug() << "Start DISK test";
    model->diskModel->set_diskSeq1mq8t1Write(0);
    model->diskModel->set_diskSeq1mq8t8Write(0);
    model->diskModel->set_diskRnd4kq32t1Write(0);
    model->diskModel->set_diskRnd4kq1t1Write(0);
    model->diskModel->set_diskSeq1mq8t1Read(0);
    model->diskModel->set_diskSeq1mq8t8Read(0);
    model->diskModel->set_diskRnd4kq32t1Read(0);
    model->diskModel->set_diskRnd4kq1t1Read(0);

    diskTest->startTest();
    model->set_currentTest(diskTest);
    double SEQ1MQ8T1_Write = diskTest->benchmark("SEQ1MQ8T1 Write", Mode::WRITE, AccessPattern::SEQ, SEQ_BLOCK, 8, 1);
    model->diskModel->set_diskSeq1mq8t1Write(SEQ1MQ8T1_Write);
    double SEQ1MQ8T8_Write = diskTest->benchmark("SEQ1MQ8T8 Write", Mode::WRITE, AccessPattern::SEQ, SEQ_BLOCK, 8, 8);
    model->diskModel->set_diskSeq1mq8t8Write(SEQ1MQ8T8_Write);
    double RND4KQ32T1_Write = diskTest->
            benchmark("RND4KQ32T1 Write", Mode::WRITE, AccessPattern::RND, RND_BLOCK, 32, 1);
    model->diskModel->set_diskRnd4kq32t1Write(RND4KQ32T1_Write);
    double RND4KQ1T1_Write = diskTest->benchmark("RND4KQ1T1 Write", Mode::WRITE, AccessPattern::RND, RND_BLOCK, 1, 1);
    model->diskModel->set_diskRnd4kq1t1Write(RND4KQ1T1_Write);

    diskTest->create_test_file();
    double SEQ1MQ8T1_Read = diskTest->benchmark("SEQ1MQ8T1 Read", Mode::READ, AccessPattern::SEQ, SEQ_BLOCK, 8, 1);
    model->diskModel->set_diskSeq1mq8t1Read(SEQ1MQ8T1_Read);
    double SEQ1MQ8T8_Read = diskTest->benchmark("SEQ1MQ8T8 Read", Mode::READ, AccessPattern::SEQ, SEQ_BLOCK, 8, 8);
    model->diskModel->set_diskSeq1mq8t8Read(SEQ1MQ8T8_Read);
    double RND4KQ32T1_Read = diskTest->benchmark("RND4KQ32T1 Read", Mode::READ, AccessPattern::RND, RND_BLOCK, 32, 1);
    model->diskModel->set_diskRnd4kq32t1Read(RND4KQ32T1_Read);
    double RND4KQ1T1_Read = diskTest->benchmark("RND4KQ1T1 Read", Mode::READ, AccessPattern::RND, RND_BLOCK, 1, 1);
    model->diskModel->set_diskRnd4kq1t1Read(RND4KQ1T1_Read);
    diskTest->delete_test_file();
    diskTest->stopTest();
    model->set_currentTest(nullptr);
}
