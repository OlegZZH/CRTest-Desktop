import QtQuick
import QtQuick.Controls.Material
import "../widgets"

Rectangle {
    id: touchTestPage
    implicitWidth: 540
    implicitHeight: 1200
    CustomButton {
        text: "<"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 20
        anchors.topMargin: 40
        z: 1
        onClicked: mainStackView.pop()
    }
    MultiPointTouchArea {
        anchors.fill: parent
        touchPoints: [
            TouchPoint {
                id: point1
            },
            TouchPoint {
                id: point2
            },
            TouchPoint {
                id: point3
            },
            TouchPoint {
                id: point4
            },
            TouchPoint {
                id: point5
            },
            TouchPoint {
                id: point6
            },
            TouchPoint {
                id: point7
            },
            TouchPoint {
                id: point8
            },
            TouchPoint {
                id: point9
            },
            TouchPoint {
                id: point10
            }
        ]
        onTouchUpdated: points => pointsTouched = points.length
    }

    Rectangle {
        width: 50
        height: 50
        color: "#af363c"
        radius: 25
        x: point1.pressed ? point1.x - 25 : -10000
        y: point1.y - 25
    }

    Rectangle {
        width: 50
        height: 50
        color: "#383d96"
        radius: 25
        x: point2.pressed ? point2.x - 25 : -10000
        y: point2.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#d67e2c"
        radius: 25
        x: point3.pressed ? point3.x - 25 : -10000
        y: point3.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#735244"
        radius: 25
        x: point4.pressed ? point4.x - 25 : -10000
        y: point4.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#c8c8c8"
        radius: 25
        x: point5.pressed ? point5.x - 25 : -10000
        y: point5.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#469449"
        radius: 25
        x: point6.pressed ? point6.x - 25 : -10000
        y: point6.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#505ba6"
        radius: 25
        x: point7.pressed ? point7.x - 25 : -10000
        y: point7.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#c29682"
        radius: 25
        x: point8.pressed ? point8.x - 25 : -10000
        y: point8.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#a0a0a0"
        radius: 25
        x: point9.pressed ? point9.x - 25 : -10000
        y: point9.y - 25
    }
    Rectangle {
        width: 50
        height: 50
        color: "#af363c"
        radius: 25
        x: point10.pressed ? point10.x - 25 : -10000
        y: point10.y - 25
    }
    property int pointsTouched: 0

    Text {
        id: text1
        color: "#50b150"
        text: pointsTouched
        font.pixelSize: 60
        anchors.centerIn: parent
        font.family: "Classic Console Neue"
    }
}
