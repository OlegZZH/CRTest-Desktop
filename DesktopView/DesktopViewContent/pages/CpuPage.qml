import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtGraphs

Item {
    id: cpuBlock
    ColumnLayout {
        id: columnLayout
        anchors.fill: parent
        GraphsView {
            id: line
            height: 250
            Layout.fillWidth: true

            clip: false
            marginRight: 25
            marginLeft: 0
            marginBottom: 0
            marginTop: 25
            enabled: false
            theme: GraphsTheme {

                plotAreaBackgroundColor: "#001f1f1f"
                labelFont.family: "Classic Console Neue"
                axisYLabelFont.family: "Classic Console Neue"
                axisXLabelFont.family: "Classic Console Neue"
                backgroundVisible: false
                labelTextColor: "#aeaeae"
                axisX.mainColor: "#aeaeae"
                axisY.mainColor: "#aeaeae"
                axisX.subColor: "#aeaeae"
                axisY.subColor: "#aeaeae"
                grid.mainColor: "#aeaeae"
                grid.subColor: "#aeaeae"
            }
            axisX: DateTimeAxis {
                id: xAxis

                lineVisible: false
                tickInterval: 5
                labelFormat: "hh:mm"
                min: localDateToUTC(new Date())
                max: localDateToUTC(new Date(new Date().getTime() + 60 * 1000))
            }
            axisY: ValueAxis {
                id: yAxis
                min: 0
                lineVisible: false
                tickInterval: (max - min) / 4
                max: 30
            }
            LineSeries {
                id: pointsLineSeries
                width: 3
                color: "#70b470"
            }
            ScatterSeries {
                id: scatterSeries

                property var pointValue
                pointDelegate: Rectangle {
                    id: rectangle
                    width: 7
                    height: 7
                    color: "#70b470"
                    radius: 4
                    Text {
                        id: valueLabel
                        visible: scatterSeries.count > 0
                        color: "#70b470"
                        text: scatterSeries.pointValue + " points"
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 10
                        font.pixelSize: 13
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "Classic Console Neue"
                    }
                }
                onPointAdded: {
                    pointValue = scatterSeries.at(0).y.toFixed(2)
                }
            }
        }
        RowLayout {
            id: buttonLayout
            Layout.bottomMargin: 20
            spacing: 20
            Layout.leftMargin: 20
            Layout.fillWidth: true
            CustomButton {
                id: perfButton
                text: "performance test"
                visible: !stopButton.visible
                enabled: benchModel.currentTest == null

                onClicked: {
                    stopButton.visible = true
                    startCpuTest()
                }
            }

            CustomButton {
                id: infinityButton
                text: "∞ test"
                visible: !stopButton.visible
                enabled: benchModel.currentTest == null

                onClicked: {
                    stopButton.visible = true
                    pointsLineSeries.clear()
                    xAxis.min = localDateToUTC(new Date(new Date().getTime(
                                                            ) - 10 * 1000))
                    benchController.startInfinityCPUTest()
                }
            }
            CustomButton {
                id: stopButton
                visible: false
                text: "stop"
                onClicked: {
                    visible = false
                    benchController.stopCPUTest()
                }
            }
        }
    }
    Connections {
        target: benchModel.cpuModel
        function onCpuOpsSecChanged(value) {
            if (value >= yAxis.max) {
                yAxis.max = value * 1.4
            }
            if (value <= yAxis.min) {
                yAxis.min = value * 0.85
            }
            var time = localDateToUTC(new Date())
            if (time >= xAxis.max) {
                xAxis.max = localDateToUTC(new Date(new Date().getTime(
                                                        ) + 1 * 60 * 1000))
            }
            scatterSeries.clear()
            pointsLineSeries.append(time, value)
            scatterSeries.append(time, value)
        }
    }
    Connections {
        target: benchController
        function onCpuTestFinished() {
            stopButton.visible = false
        }
    }
    function startCpuTest() {
        pointsLineSeries.clear()
        xAxis.min = localDateToUTC(new Date(new Date().getTime() - 10 * 1000))
        return benchController.startCPUTest()
    }
    function localDateToUTC(date) {
        return new Date(date.getTime() - date.getTimezoneOffset() * 60000)
    }
}
