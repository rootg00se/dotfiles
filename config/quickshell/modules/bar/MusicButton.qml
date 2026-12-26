import Quickshell.Services.Mpris
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

import qs.components

ClippingRectangle {
    id: root
    
    readonly property var player: Mpris.players.values.find(p => p.identity === "Spotify")
        ?? Mpris.players.values[0] ?? null

    visible: player !== null
    anchors.horizontalCenter: parent?.horizontalCenter
    width: 32
    height: 32
    radius: 8
    color: "#262626"

    Image {
        anchors.fill: parent
        source: root.player?.trackArtUrl ?? ""
        fillMode: Image.PreserveAspectCrop
    }

    MouseArea {
        anchors.fill: parent
        onClicked: popup.visible = !popup.visible
    }

    SidePopup {
        id: popup
        target: root

        ClippingRectangle {
            Layout.alignment: Qt.AlignHCenter
            implicitWidth: 200
            implicitHeight: 200
            radius: 10
            color: "#262626"

            Image {
                anchors.fill: parent
                source: root.player?.trackArtUrl ?? ""
                fillMode: Image.PreserveAspectCrop
            }
        }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            text: root.player?.trackTitle ?? ""
            color: "white"
            font.pixelSize: 15
            font.bold: true
        }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            text: root.player?.trackArtist ?? ""
            color: "#a0a0a0"
        }

        PopupRow {
            text: "Предыдущий"
            onClicked: root.player?.previous()
        }

        PopupRow {
            text: root.player?.isPlaying ? "Пауза" : "Играть"
            onClicked: root.player?.togglePlaying()
        }

        PopupRow {
            text: "Следующий"
            onClicked: root.player?.next()
        }
    }
}