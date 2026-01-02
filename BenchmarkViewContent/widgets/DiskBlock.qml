import QtQuick.Layouts
import QtQuick
import QtGraphs
import QtQuick.Controls.Material

BaseTestBlock {
    id: diskBlock
    imageSource: "../images/disk.svg"
    textLabel: "disk"
    Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
    implicitHeight: columnLayout.implicitHeight
    Legend {
        id: item1
        anchors.right: parent.right
        anchors.rightMargin: 85
        anchors.top: parent.top
        anchors.topMargin: 30
        rectangleColor: readBarSet.color
        rectangleBorderwidth: readBarSet.borderWidth
        rectangleBordercolor: readBarSet.borderColor
    }
    Legend {
        id: item2
        anchors.right: parent.right
        anchors.rightMargin: 85
        anchors.top: parent.top
        anchors.topMargin: 50
        legendText: "Write"
        rectangleColor: writeBarSet.color
        rectangleBorderwidth: writeBarSet.borderWidth
        rectangleBordercolor: writeBarSet.borderColor
    }

    ColumnLayout {
        id: columnLayout
        anchors.fill: parent

        RowLayout {
            id: rowLayout
            Layout.fillHeight: true
            Layout.rightMargin: 20
            Layout.leftMargin: 0
            Layout.topMargin: 20
            Layout.fillWidth: true

            GraphsView {
                id: barRead
                height: 190
                Layout.fillWidth: true
                Layout.fillHeight: true
                marginRight: 0

                marginLeft: 0
                marginBottom: 0
                marginTop: 0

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
                axisX: BarCategoryAxis {
                    categories: ["SEQ1M\nQ8T1", "SEQ1M\nQ8T8", "RND4K\nQ32T1", "RND4K\nQ1T1"]
                }
                axisY: ValueAxis {
                    id: yAxis
                    min: 20
                    max: 100
                    tickInterval: (max - min) / 5
                }

                BarSeries {
                    barWidth: 0.9
                    labelsVisible: true
                    barsType: BarSeries.BarsType.Groups
                    barDelegate: Rectangle {
                        id: delegateBar
                        property color barColor
                        property color barBorderColor
                        property real barBorderWidth
                        property real barValue
                        color: barColor
                        border.color: barBorderColor
                        border.width: barBorderWidth
                        radius: 5
                        Text {
                            id: name
                            visible: !delegateBar.barValue < 1
                            text: barValue.toFixed(1)
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.fill: parent
                            anchors.leftMargin: 0
                            anchors.rightMargin: 0
                            anchors.topMargin: 0
                            anchors.bottomMargin: 70
                            color: "#fff"
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            font.pointSize: 16
                            rotation: -90
                            font.family: "Classic Console Neue"
                        }
                    }
                    BarSet {
                        id: readBarSet
                        values: [benchModel.diskModel.diskSeq1mq8t1Read, benchModel.diskModel.diskSeq1mq8t8Read, benchModel.diskModel.diskRnd4kq32t1Read, benchModel.diskModel.diskRnd4kq1t1Read]
                        borderWidth: 2
                        color: "#373F26"
                        labelColor: "#e6dc0b0b"
                        label: "Label"
                        borderColor: "#DBEB00"
                        onValueChanged: function (i) {
                            if (values[i] >= yAxis.max) {
                                yAxis.max = values[i] * 1.2
                            }
                            if (values[i] <= yAxis.min) {
                                yAxis.min = values[i] * 0.8
                            }
                        }
                    }
                    BarSet {
                        id: writeBarSet

                        values: [benchModel.diskModel.diskSeq1mq8t1Write, benchModel.diskModel.diskSeq1mq8t8Write, benchModel.diskModel.diskRnd4kq32t1Write, benchModel.diskModel.diskRnd4kq1t1Write]
                        borderWidth: 2
                        color: "#3f2b26"
                        label: "some"
                        borderColor: "#eb2400"
                        onValueChanged: function (i) {
                            if (values[i] >= yAxis.max) {
                                yAxis.max = values[i] * 1.2
                            }
                            if (values[i] <= yAxis.min) {
                                yAxis.min = values[i] * 0.8
                            }
                        }
                    }
                }
            }
        }
        RowLayout {
            spacing: 20
            Layout.bottomMargin: 20
            Layout.leftMargin: 20
            enabled: benchModel.currentTest == null

            CustomButton {
                id: customButton
                text: "Start"
                onClicked: {
                    startDiskTest()
                }
            }
        }
    }
    function startDiskTest() {
        return benchController.startDISKTest()
    }
}
