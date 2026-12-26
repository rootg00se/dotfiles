import QtQuick
import QtQuick.Layouts

Rectangle {
    id: row
    property alias text: label.text
    signal clicked()

    Layout.fillWidth: true
    implicitHeight: 28
    radius: 6
    color: mouse.containsMouse ? "#262626" : "transparent"

    Text {
        id: label
        anchors.fill: parent
        anchors.leftMargin: 8
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        color: "white"
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        onClicked: row.clicked()
    }
}