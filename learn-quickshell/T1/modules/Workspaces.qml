import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

 RowLayout {
    id: root
    // anchors{left: parent.left; verticalCenter: parent.verticalCenter; leftMargin: 10;}
    spacing: 10
    
    Repeater {
        model: 9
        Text {
            property var isActive: Hyprland.focusedWorkspace?.id === (index + 1)
            text: index + 1
            color: isActive ? "aqua" : "grey"
            MouseArea {
                anchors.fill: parent
                onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = ${index+1}})`)
                cursorShape: Qt.PointingHandCursor
            }
        }
    }
}