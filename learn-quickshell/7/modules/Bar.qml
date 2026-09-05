import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.config
import qs.services

PanelWindow {
    id: bar
    color: Theme.bg0
    anchors {top: true; right: true; left: true}
    implicitHeight: 28

    property bool panelOpen: false

    Rectangle {
        id: btn
        anchors.centerIn: parent
        width: 100
        height: 26
        radius: 6

        color: mouse.containsMouse ? Theme.bg2 : Theme.bg1

        Text {
            anchors.centerIn: parent
            text: bar.parnelOpen ? "close" : "panel"
            color: Theme.fg
        }

        MouseArea {
            id: mouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: bar.panelOpen = !bar.panelOpen
        }
    }

    LazyLoader {
        id: launcherLoader
        loading: true // use sparingly for heavy, low use items (e.g. launcher, command panel, etc)
        // active: true // -- recommend not use
    
        PopupWindow {
            id: popup
            anchor {
                window: bar
                rect.x: bar.width/2 - implicitWidth/2
                rect.y: bar.implicitHeight
            }
            implicitHeight: 220
            implicitWidth: 300
            color: Theme.bg2
            visible: bar.panelOpen

            Text {
                anchors.centerIn: parent
                text: "I am a popup"
                color: Theme.fg
            }
        }
    }

    // RowLayout {
    //     anchors.fill: parent
    //     anchors.rightMargin: 14
    //     anchors.leftMargin: 14
    //     spacing: 6
    //     HoverChip { text: "myShell" }
    //     Item { Layout.fillWidth: true }
    //     HoverChip { text: Clock.time }
    // }
}