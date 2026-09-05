import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.services

Rectangle {
    id: clockBtn

    property bool clockClick: false

    Layout.preferredHeight: 25
    Layout.preferredWidth: 40
    color: clockClick ? "blue" : clockMA.containsMouse ? "aqua" : "transparent"
    // color: clockMA.containsMouse ? "aqua" : clockClick ? "blue" : "transparent"
    radius: 5
    Text {
        anchors.centerIn: clockBtn
        text: ClockSvc.time 
        color: clockClick ? "white" : clockMA.containsMouse ? "black" : "white"
    }
    MouseArea {
        id: clockMA
        hoverEnabled: true
        anchors.fill: parent
        onClicked: clockBtn.clockClick = !clockBtn.clockClick
    }

    Calendar {
        anchor {
            window: root
            rect.x: root.width/2 - implicitWidth/2
            rect.y: pill.implicitHeight + 5
        }
        opened: clockBtn.clockClick
    }
} 