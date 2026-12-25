import Quickshell.Io
import QtQuick

Column {
    id: root
    property var levels: Array(10).fill(0)

    anchors.horizontalCenter: parent?.horizontalCenter
    spacing: 2

    Process {
        running: true
        command: ["sh", "-c", `printf '%s\n' \
            '[general]' 'bars=10' 'framerate=30' \
            '[output]' 'method=raw' 'raw_target=/dev/stdout' \
            'data_format=ascii' 'ascii_max_range=100' 'channels=mono' \
            | cava -p /dev/stdin`]

        stdout: SplitParser {
            onRead: data => root.levels = data.split(";").slice(0, 10).map(Number)
        }
    }

    Repeater {
        model: 10

        Item {
            required property int index
            width: 28
            height: 3

            Rectangle {
                anchors.centerIn: parent
                width: Math.max(3, parent.width * (root.levels[index] ?? 0) / 100)
                height: parent.height
                radius: 2
                color: "#ffffff"

                Behavior on width {
                    NumberAnimation { duration: 60 }
                }
            }
        }
    }
}