import Quickshell
import QtQuick

import qs.config

Rectangle {
    id: root

    property bool clicked: false
    property string content: ""
    property string subcontent: ""

    implicitWidth: textfield.width + 16
    implicitHeight: textfield.height + 8

    // anchors.verticalCenter: parent.verticalCenter

    radius: 5

    color: ma.containsMouse ? Theme.bg4 : clicked ? Theme.bg3 : Theme.bg0

    Row {
        id: textfield
        spacing: 3
        anchors.centerIn: parent
        Text {
            id: txt
            anchors.verticalCenter: parent.verticalCenter
            text: root.content
            font {
                family: Theme.fontFamily
                pixelSize: Theme.fontSize
            }
            color: Theme.fg
        }
        Text {
            id: subtxt
            anchors.verticalCenter: parent.verticalCenter
            text: root.subcontent
            font {
                family: Theme.fontFamily
                pixelSize: Theme.fontSizeSub
            }
            color: Theme.grey2
        }

    }
    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.clicked = !root.clicked
    }
}