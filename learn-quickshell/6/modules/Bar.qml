import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.config
import qs.services

PanelWindow {
    color: Theme.bg0
    anchors {top: true; right: true; left: true}
    implicitHeight: 28

    RowLayout {
        anchors.fill: parent
        anchors.rightMargin: 14
        anchors.leftMargin: 14
        spacing: 6
        HoverChip { text: "myShell" }
        Item { Layout.fillWidth: true }
        HoverChip { text: Clock.time }
    }
}