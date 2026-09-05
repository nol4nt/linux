import QtQuick
import Quickshell

Rectangle {
    id: container
    property bool toggle: false

    implicitHeight: 15
    implicitWidth: height * 2
    radius: height/2

    color: toggle ? "blue" : "white"
    border.color: "grey"
    border.width: 1
    
    Rectangle {
        anchors {
            verticalCenter: container.verticalCenter
        }
        x: toggle ? container.width-width-2 : 2
        implicitHeight: container.height - 4
        implicitWidth: height
        radius: height/2
        color: toggle ? "white" : "black"

        Behavior on x {
            NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
        }
        
        Behavior on color {
            ColorAnimation { duration: 150 }
        }
    }
}