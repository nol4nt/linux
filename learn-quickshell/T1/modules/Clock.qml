import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.modules
import qs.services

Rectangle {
    id: clockBtn

    property bool clockClick: false

    implicitHeight: 25
    implicitWidth: 40
    color: clockClick ? "aqua" : clockMA.containsMouse ? "aqua" : "transparent"
    // color: clockMA.containsMouse ? "aqua" : clockClick ? "blue" : "transparent"
    radius: 5
    Text {
        anchors.centerIn: clockBtn
        text: ClockSvc.time 
        color: clockClick ? "black" : clockMA.containsMouse ? "black" : "white"
        font {
            family: "Ubuntu"
            pixelSize: 13
        }
    }
    MouseArea {
        id: clockMA
        hoverEnabled: true
        anchors.fill: parent
        onClicked: clockBtn.clockClick = !clockBtn.clockClick
    }

    Calendar {
        anchor {
            window: bar
            rect.x: bar.width/2 - width/2
            rect.y: bar.implicitHeight + 5
        }
        opened: clockBtn.clockClick
    }
} 