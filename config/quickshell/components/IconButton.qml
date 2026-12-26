import QtQuick

Text {
    id: btn

    signal clicked()
    signal doubleClicked()

    anchors.horizontalCenter: parent?.horizontalCenter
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