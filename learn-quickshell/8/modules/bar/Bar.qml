import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.config
import qs.services

PanelWindow {
    id: bar

    required property var modelData
    screen: modelData

    anchors {top: true; right: true; left: true}
    implicitHeight: Theme.barHeight
    color: Theme.barTint

    // BLUR
    // creates a Wlr layer matching the namespace so that we can make
    // hyprland recognize it and apply a blur effect
    // hyprland.conf
    // hl.layer_rule({
        // match = { namespace = "ink-bar" },
        // blur = true,
        // ignore_alpha = 0.5
    // })
    WlrLayershell.namespace: "ink-bar"
    WlrLayershell.layer: WlrLayer.Top
    exclusiveZone: implicitHeight

    // WORKSPACES
    Workspaces {
        monitorName: bar.modelData.name
        anchors {
            left: parent.left
            leftMargin: 16
            verticalCenter: parent.verticalCenter
        }
    }

    // OUTLINE
    // Rectangle {
    //     anchors {
    //         left: parent.left
    //         right: parent.right
    //         bottom: parent.bottom
    //     }
    //     height: 2
    //     color: Theme.outline
    // }

}