import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

import qs.services
import qs.modules
import qs.config
import qs.components

PanelWindow {
    id: bar
    anchors{top: true; left: true; right: true;}

    implicitHeight: 30
    color: Theme.bg0


    // Workspaces { 
    //     anchors.left: parent.left
    //     anchors.verticalCenter: parent.verticalCenter
    //     anchors.leftMargin: 10
    // }

    // CLOCK
    Clock { 
		anchors.horizontalCenter: parent.horizontalCenter
		anchors.verticalCenter: parent.verticalCenter
	}

    Row {
        anchors {right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 10;}
        spacing: 10

        Network { 
            anchors.verticalCenter: parent.verticalCenter 
        }

        Audio {
            anchors.verticalCenter: parent.verticalCenter 
        }

        Bluetooth {
            anchors.verticalCenter: parent.verticalCenter
        }

        Battery {
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    Launcher {
        id: launcher
    }

    GlobalShortcut {
        id: launcherShortcut
        name: "launcher"
        description: "Open application launcher"

        onPressed: launcher.toggle()
    }
}