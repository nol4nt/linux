import QtQuick
import qs.config

Rectangle {
    id: root
    property string text: ""

    implicitHeight: 24
    implicitWidth: label.implicitWidth + 16
    radius: 6
    color: mouse.containsMouse ? Theme.bg2 : "transparent"

    Behavior on color { ColorAnimation {duration: 150}}

    Text {
        id: label
        anchors.centerIn: parent
        text: root.text
        color: Theme.fg
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
    }
}