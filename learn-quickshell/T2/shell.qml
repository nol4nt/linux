import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components

PanelWindow {
    id: root
    anchors{top: true; left: true; right: true;}
    implicitHeight: 30
    color: "transparent"
    Rectangle {
        id: pill
        anchors.topMargin: 5
        anchors.centerIn: parent
        implicitWidth: content.width + 50
        implicitHeight: 25
        color: "black"
        radius: 12

        property bool panelOpen: false

        RowLayout {
            id: content
            anchors {
                verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter
            }
            spacing: 10
            Text {
                text: "workspace"
                color: "white"
            }
            Clock {}
            
            Text {
                text: "net"
                color: "white"
            }
            Text {
                text: "bat"
                color: "white"
            }
        }
    }
}