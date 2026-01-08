import "../widgets"
import QtQuick

CustomButton {
    id: customButton
    width: 36
    text: ""
    state: "opened"
    property alias textLabel: text1.text
    property int openedWidth: 400
    height: 36
    background: Rectangle {
        id: rectangle6
        color: customButton.down ? Qt.darker("#2c642c") : "#0d140c"
        border.color: "#51b251"
        border.width: 3
        Image {
            id: icon
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.rightMargin: 6
            anchors.topMargin: 6
            source: "../images/info.svg"
        }
    }
    Text {
        id: text1
        opacity: 0
        color: "#50b150"
        text: qsTr("text")
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: 6
        anchors.rightMargin: 36
        anchors.topMargin: 6
        wrapMode: Text.WordWrap
        font.pointSize: 14
        font.family: "Classic Console Neue"
    }
    onClicked: {
        if (state === "") {
            state = "opened"
        } else {
            state = ""
        }
    }
    states: [
        State {
            name: "opened"
            PropertyChanges {
                target: text1
                opacity: 1
            }
            PropertyChanges {
                target: customButton
                width: openedWidth
                height: text1.implicitHeight + 12 < 36 ? 36 : text1.implicitHeight + 12
            }
        }
    ]
    transitions: [
        Transition {
            to: "opened"
            SequentialAnimation {
                PropertyAnimation {
                    properties: "width,height"
                    easing.bezierCurve: [0.00822, 0.99, 0.589, 1.01, 1, 1]
                    duration: 250
                }
                PropertyAnimation {
                    target: text1
                    property: "opacity"
                    duration: 150
                }
            }
        },
        Transition {
            to: ""
            SequentialAnimation {
                PropertyAnimation {
                    target: text1
                    property: "opacity"
                    duration: 150
                }
                PropertyAnimation {
                    properties: "width,height"
                    duration: 250
                    easing.bezierCurve: [0.00822, 0.99, 0.589, 1.01, 1, 1]
                }
            }
        }
    ]
}
