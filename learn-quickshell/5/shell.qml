// Annimation
// bahavior

import Quickshell
import QtQuick
import QtQuick.Layouts

// FloatingWindow {
//     id: root
//     color: "#040e0d"
//     implicitHeight: 100
//     implicitWidth: 600

//     property real pos: 20

//     Rectangle {
//         id: box
//         color: "#3dd1b0"

//         x: root.pos
//         Behavior on x {
//             NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
//         }
//         y: 60

//         width: 40
//         height: 40
//         radius: 8
//     }

//     MouseArea {
//         anchors.fill: parent
//         onClicked: root.pos = root.pos === 20 ? 240 : 20
//     }

//     Rectangle {
//         id: ball

//         x: root.pos
//         y: 100

//         width: 36
//         height: 36
//         radius: 18
//         color: "#e89888"

//         Behavior on x {
//             SpringAnimation {
//                 spring: 3
//                 damping: 0.3
//             }
//         }
//     }

//     // States & Transitions

//     Rectangle {
//         id: card
//         x: 20
//         y: 140
//         width: 60
//         height: 60
//         radius: 8
//         color: "#1d6311"

//         states: State {
//             name: "open"
//             when: cardMouse.containsMouse
//             PropertyChanges { target: card; width: 200; color: "#3dd1b0"}
//         }

//         transitions: Transition {
//             NumberAnimation { properties: "width"; duration: 200; easing.type: Easing.OutCubic }
//             ColorAnimation { duration: 200 }
//         }

//         MouseArea {
//             id: cardMouse
//             anchors.fill: parent
//             hoverEnabled: true
//         }
//     }
// }

// HOVER ANIMATION FOR CLICKABLE OBJECTS

// import qs.services

// PanelWindow {
//     id: bar
//     anchors.top: true
//     anchors.right: true
//     anchors.left: true
//     implicitHeight: 28

//     color: "#0a1816"

//     RowLayout {
//         anchors.fill: parent
//         anchors.leftMargin: 14
//         anchors.rightMargin: 14

//         Rectangle {
//             id: clockChip

//             implicitWidth: clockText.implicitWidth + 16
//             implicitHeight: 24
            
//             radius: 6

//             color: clockMouse.containsMouse ? "#1d3631" : "transparent"

//             Behavior on color { ColorAnimation { duration: 150 }}
            
//             Text {
//                 id: clockText
//                 anchors.centerIn: parent

//                 color: "#f5e2c5"
//                 text: Clock.time 
//                 font.pixelSize: 14

//                 font {
//                     family: "SF Pro Display"
//                     weight: 500
//                 }
//             }

//             MouseArea {
//                 id: clockMouse
//                 anchors.fill: parent
//                 hoverEnabled: true
//             }
//         }
//     }
// }

// TOGGLE BUTTON

FloatingWindow {
    id: root
    implicitHeight: 100
    implicitWidth: 100
    color: "#040e0d"

    Rectangle {
        id: track
        x: 20
        y: 20
        
        height: width/2; radius: height/2; width: 40;

        property bool on: false

        color: on ? "#3dd1b0" : "#1d3631"

        Behavior on color { ColorAnimation { duration: 150 }}

        Rectangle {
            id: knob
            height: track.height * 0.8; width: knob.height; radius: height/2;
            anchors.verticalCenter: parent.verticalCenter
            x: track.on ? track.width - width - track.height*0.1 : track.height*0.1
            color: track.on ? "#1d3631" : "#f5e2c5"

            Behavior on x {NumberAnimation{ duration: 150; easing.type: Easing.OutCubic}}
            
            Behavior on color {ColorAnimation { duration: 150 }}

        }

        MouseArea {
            id: toggleMouse
            anchors.fill: parent
            onClicked: track.on = !track.on
        }
    }
}

