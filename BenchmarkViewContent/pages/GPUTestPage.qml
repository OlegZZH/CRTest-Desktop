import QtQuick
import QtQuick.Controls.Material
import QtQuick3D
import "../widgets"
import QtQuick3D.Helpers
import Generated.QtQuick3D.DUCK

Item {
    id: item1
    implicitWidth: 540
    implicitHeight: 1200
    Component.onCompleted: {
        crtEffect.visible = false
    }
    Component.onDestruction: {
        crtEffect.visible = mainWindow.crtEffectVisible
    }
    CustomButton {
        id: customButton
        text: "<"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 20
        anchors.topMargin: 40
        z: 4
        font.family: "Classic Console Neue"
        onClicked: {
            mainStackView.pop()
        }
    }

    Item {
        id: __materialLibrary__

        PrincipledMaterial {
            id: redMaterial
            baseColorMap: waterTexture
            objectName: "redMaterial"
            baseColor: "#00007eff"
        }

        Texture {
            id: waterTexture
            source: "../images/water.png"
            objectName: "WaterTexture"
        }
    }

    SpinBox {
        id: spinBox
        value: 5
        anchors.left: customButton.right
        anchors.top: parent.top
        anchors.leftMargin: 20
        anchors.topMargin: 40
        to: 10
        from: 1
        font.pointSize: 14
        font.family: "Classic Console Neue"
        contentItem: Image {
            id: name
            width: 20

            height: 20
            source: "../images/duck.svg"
            fillMode: Image.Pad
            sourceSize.height: 20
            sourceSize.width: 20
        }

        up.indicator: Rectangle {
            x: spinBox.mirrored ? 0 : parent.width - width
            height: parent.height
            color: "#00f6f6f6"
            implicitWidth: 36
            implicitHeight: 36
            border.color: "#50b150"
            border.width: 3

            Text {
                text: "+"
                color: "#21be2b"
                anchors.fill: parent
                fontSizeMode: Text.Fit
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pointSize: 14
                font.family: "Classic Console Neue"
            }
        }

        down.indicator: Rectangle {
            x: spinBox.mirrored ? parent.width - width : 0
            height: parent.height
            color: "#00f6f6f6"
            implicitWidth: 36
            implicitHeight: 36
            border.color: "#50b150"
            border.width: 3

            Text {
                text: "-"
                color: "#50b150"
                anchors.fill: parent
                font.pixelSize: 14
                fontSizeMode: Text.Fit
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.family: "Classic Console Neue"
            }
        }

        background: Rectangle {
            color: "#00ffffff"
            implicitWidth: 140
            border.color: "#50b150"
            border.width: 3
        }
    }

    View3D {
        id: extendedView3D
        anchors.fill: parent
        environment: sceneEnvironment
        ExtendedSceneEnvironment {
            id: sceneEnvironment
            antialiasingQuality: SceneEnvironment.High
            antialiasingMode: SceneEnvironment.MSAA
        }
        Repeater3D {
            model: 10
            NumberAnimation on eulerRotation.y {
                duration: 30000
                to: 360
                running: true
                loops: -1
            }
            delegate: Node {
                id: scene
                eulerRotation.y: index * 36

                Repeater3D {
                    id: repeater

                    z: 453.14001
                    model: spinBox.value

                    delegate: Duck {
                        id: duck
                        x: getRandomInRange(-100, 100)
                        eulerRotation.y: 82
                        z: index * getRandomInRange(0, 50)
                        scale: Qt.vector3d(50, 50, 50)
                        SequentialAnimation on y {
                            loops: Animation.Infinite
                            PropertyAnimation {
                                easing.bezierCurve: [0.165, 0.84, 0.44, 1, 1, 1]
                                duration: getRandomInRange(500, 700)
                                to: getRandomInRange(-70, -50)
                            }
                            PropertyAnimation {
                                duration: getRandomInRange(500, 700)
                                easing.bezierCurve: [0.55, 0.055, 0.675, 0.19, 1, 1]

                                to: getRandomInRange(-60, -40)
                            }
                        }
                    }
                }
            }
        }

        PerspectiveCamera {
            id: sceneCamera
            x: -1590.333
            y: 1647.53
            eulerRotation.z: 0.00661
            eulerRotation.y: -104.68627
            eulerRotation.x: -45.00763
            z: -425.64038
        }
        AxisHelper {
            id: axisHelper
            x: 0
            z: 0
        }

        Model {
            id: plane
            source: "#Rectangle"
            eulerRotation.x: -90
            eulerRotation.y: 0
            eulerRotation.z: 0
            scale.y: 100
            scale.x: 100
            materials: redMaterial
        }

        PointLight {
            id: pointLight
            y: 300
            visible: true
            quadraticFade: 0.92664
            shadowMapQuality: Light.ShadowMapQualityMedium
            castsShadow: true
            brightness: 20
        }
    }

    DebugView {
        visible: true

        source: extendedView3D
        anchors.centerIn: parent
        scale: 0.7
        resourceDetailsVisible: false
    }

    function getRandomInRange(min, max) {
        return Math.random() * (max - min) + min
    }
}

/*##^##
Designer {
    D{i:0;cameraSpeed3d:25;cameraSpeed3dMultiplier:1;matPrevEnvDoc:"SkyBox";matPrevEnvValueDoc:"preview_studio";matPrevModelDoc:"#Sphere"}
D{i:12;cameraSpeed3d:19;cameraSpeed3dMultiplier:1}D{i:16;cameraSpeed3d:25;cameraSpeed3dMultiplier:1}
}
##^##*/

