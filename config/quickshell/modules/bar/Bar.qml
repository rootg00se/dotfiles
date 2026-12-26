import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Hyprland
import Quickshell.Bluetooth
import Quickshell.Networking
import Quickshell.Services.SystemTray

Variants {
    model: Quickshell.screens

    PanelWindow {
        required property var modelData

        screen: modelData
        anchors.top: true
        anchors.bottom: true
        anchors.left: true
        color: "transparent"
        margins.left: 5
        margins.top: 9
        margins.bottom: 9
        implicitWidth: 60
        exclusiveZone: 45

        Rectangle {
            id: bar
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            width: 45
            color: "#0e0e0e"
            radius: 10

            component IconButton: Text {
                id: btn
                signal clicked()
                signal doubleClicked()

                anchors.horizontalCenter: parent.horizontalCenter
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 18
                color: "white"

                MouseArea {
                    anchors.fill: parent
                    anchors.margins: -4
                    cursorShape: Qt.PointingHandCursor
                    onClicked: btn.clicked()
                    onDoubleClicked: btn.doubleClicked()
                }
            }

            SystemClock {
                id: clock
                precision: SystemClock.Minutes
            }


            Column {
                anchors.top: parent.top
                anchors.topMargin: 12
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 6

                IconButton {
                    text: "\uf303"
                    font.pixelSize: 20
                }

                Item {
                    width: 1
                    height: 15
                }

                Repeater {
                    model: Hyprland.workspaces

                    Rectangle {
                        required property var modelData

                        visible: modelData.id > 0
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: 26
                        height: 26
                        radius: 4
                        color: modelData.focused ? "#ffffff" : "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: modelData.id
                            color: modelData.focused ? "#0e0e0e" : "white"
                            font.pixelSize: 12
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + modelData.id + " })")
                        }
                    }
                }

                Item {
                    width: 1
                    height: 20
                }

                Column {
                    spacing: 10
                    anchors.horizontalCenter: parent.horizontalCenter

                    Repeater {
                        model: SystemTray.items

                        delegate: Rectangle {
                            id: trayItem
                            required property var modelData

                            width: 20
                            height: 20
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: "transparent"

                            Image {
                                source: modelData.icon ?? ""
                                anchors.fill: parent
                                sourceSize: Qt.size(width, height)
                                fillMode: Image.PreserveAspectCrop

                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: trayItem.modelData.activate()
                            }
                        }    
                    }
                }
            }

            Text {
                anchors.centerIn: parent
                width: 280
                rotation: -90
                horizontalAlignment: Text.AlignHCenter
                elide: Text.ElideRight
                text: ToplevelManager.activeToplevel?.title ?? "Desktop"
                color: "white"
                font.pixelSize: 13
            }

            Column {
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 12
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 12

                MusicButton { }
                Cava {}

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    horizontalAlignment: Text.AlignHCenter
                    text: Qt.formatDateTime(clock.date, "hh\nmm")
                    color: "white"
                    font.pixelSize: 16
                }

                IconButton {
                    text: "\uf1eb"
                    opacity: Networking.wifiEnabled ? 1 : 0.4
                    font.pixelSize: 16
                    onClicked: Quickshell.execDetached(["kitty", "-e", "nmtui"])
                }

                IconButton {
                    text: "\uf293"
                    opacity: Bluetooth.defaultAdapter?.enabled ? 1 : 0.4
                    font.pixelSize: 16
                    onClicked: Quickshell.execDetached(["sh", "-c", "blueman-manager"])
                }

                IconButton {
                    text: "\uf011"
                    color: "#e73354"
                    onDoubleClicked: Quickshell.execDetached(["systemctl", "poweroff"])
                }
            }
        }   

        Shape {
            id: bump

            readonly property real slope: 30

            anchors.left: bar.right
            anchors.leftMargin: -1
            anchors.verticalCenter: bar.verticalCenter
            width: 12
            height: 200
            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                fillColor: bar.color
                strokeColor: "transparent"
                startX: 0
                startY: 0

                PathCubic {
                    x: bump.width
                    y: bump.slope
                    control1X: 0
                    control1Y: bump.slope / 2
                    control2X: bump.width
                    control2Y: bump.slope / 2
                }

                PathLine {
                    x: bump.width
                    y: bump.height - bump.slope
                }

                PathCubic {
                    x: 0
                    y: bump.height
                    control1X: bump.width
                    control1Y: bump.height - bump.slope / 2
                    control2X: 0
                    control2Y: bump.height - bump.slope / 2
                }

            }

        }

    }

}
