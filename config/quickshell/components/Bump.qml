import QtQuick
import QtQuick.Shapes
import Quickshell

Shape {
    id: bump

    readonly property real slope: 30
    required property Rectangle target

    anchors.left: target.right
    anchors.leftMargin: -1
    anchors.verticalCenter: target.verticalCenter

    width: 12
    height: 200
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        fillColor: target.color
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