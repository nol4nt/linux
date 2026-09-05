import QtQuick
import Quickshell
import Quickshell.Wayland

import qs.config

Scope {
    id: root
    required property var modelData
    readonly property int radius: 12

    component Corner: PanelWindow {
        id: win
        property real rot: 0

        screen: root.modelData
        color: "transparent"

        implicitHeight: root.radius
        implicitWidth: root.radius

        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "ink-corner"
        exclusionMode: ExclusionMode.Ignore
        mask: Region () // empty input region

        Canvas {
            anchors.fill: parent
            rotation: win.rot

            onPaint: {
                const ctx = getContext("2d")
                const s = width

                ctx.clearRect(0, 0, s, s)
                ctx.fillStyle = Theme.barTint
                ctx.beginPath()
                ctx.moveTo(0, 0)
                ctx.lineTo(s, 0)
                ctx.arc(s, s, s, 1.5*Math.PI, Math.PI, true)
                ctx.closePath()
                ctx.fill()
            }
        }
    }
    Corner {
        anchors.top: true
        anchors.left: true
        margins.top: Theme.barHeight
        rot: 0
    }
    Corner {
        anchors.top: true
        anchors.right: true
        margins.top: Theme.barHeight
        rot: 90
    }
    Corner {
        anchors.bottom: true
        anchors.left: true
        rot: 270
    }
    Corner {
        anchors.bottom: true
        anchors.right: true
        rot: 180
    }
}