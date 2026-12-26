import Quickshell
import QtQuick
import QtQuick.Layouts

PopupWindow {
    id: root
    required property Item target
    default property alias content: column.data

    anchor.item: target
    anchor.edges: Edges.Right
    anchor.gravity: Edges.Right
    implicitWidth: 284
    implicitHeight: column.implicitHeight + 24
    color: "transparent"
    grabFocus: true

    Rectangle {
        anchors.fill: parent
        anchors.leftMargin: 24
        color: "#0e0e0e"
        radius: 10

        ColumnLayout {
            id: column
            anchors.fill: parent
            anchors.margins: 12
            spacing: 4
        }
    }
}