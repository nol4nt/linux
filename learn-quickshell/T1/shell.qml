import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Quickshell.Hyprland

import qs.services
import qs.modules

PanelWindow {
    id: bar
    anchors{top: true; left: true; right: true;}

    implicitHeight: 24
    color: "black"


    Workspaces { 
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 10
    }

    Clock { anchors.horizontalCenter: parent.horizontalCenter}

    RowLayout {
        anchors {right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 10;}
        spacing: 10

        Audio{}
        Network{}
        Battery{}
    }
}