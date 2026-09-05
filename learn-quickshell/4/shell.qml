// Live Data and the Service Pattern

// Three methods for quickshell to obtain data
// 1. Run a command like `date` which returns `Sun Aug 30 12:58:59 PM EDT 2026`
// 2. Use a built in object for common items (e.g. clock, batter, etc)
// 3. Read a file (e.g. a system file) and react when they change

import Quickshell
// import Quickshell.Io // for example 1 & 3
import QtQuick
import QtQuick.Layouts

// EXAMPLE 1 - run process from within quickshell

// FloatingWindow {
//     id: root
//     implicitWidth: 300
//     implicitHeight: 100

//     color: "#0a1816"

//     property string procTime: "(waiting)"

//     Process {
//         id: dateProc
//         running: true
//         command: ["date", "+%H:%M:%S"]
//         stdout: StdioCollector {
//             onStreamFinished: root.procTime = this.text.trim() // include trim to avoid `\n`
//         }
//     }
//     Timer {
//         interval: 1000
//         running: true
//         repeat: true
//         onTriggered: dateProc.running = true
//     }
//     Text {
//         anchors.centerIn: parent
//         text: root.procTime
//         color: "#f5e2c5"
//         font.pixelSize: 28
//     }
// }

// EXAMPLE 2 - use builtin function

// PanelWindow {
//     anchors.top: true
//     anchors.right: true
//     anchors.left: true
//     implicitHeight: 28

//     color: "#0a1816"

//     SystemClock {
//         id: clock
//         precision: SystemClock.Minutes
//     }

//     Text {
//         color: "#f5e2c5"
//         anchors.centerIn: parent
//         text: Qt.formatDateTime(clock.date, "hh:mm | ddd, d MMM")
//         font.pixelSize: 12
//     }
// }

// EXAMPLE 3 - load information from file

// PanelWindow {
//     anchors.top: true
//     anchors.right: true
//     anchors.left: true
//     implicitHeight: 28

//     color: "#0a1816"

//     FileView {
//         id: fv
//         path: "/tmp/note.txt"
//         watchChanges: true
//         onFileChanged: reload()
//     }

//     Text {
//         color: "#f5e2c5"
//         anchors.centerIn: parent
//         text: fv.text().trim()
//         font.pixelSize: 12
//     }
// }

// EXAMPLE 4 - SINGLETON

import qs.services

PanelWindow {
    id: bar
    anchors.top: true
    anchors.right: true
    anchors.left: true
    implicitHeight: 28

    color: "#0a1816"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14

        Text {
            text: Greeting.text
            color: "#f5e2c5"
            Layout.fillWidth: true
        }
        Text {
            color: "#f5e2c5"
            text: Clock.time + ":" + Clock.date
            font.pixelSize: 12

            font {
                family: "SF Pro Display"
                weight: 500
            }
        }
    }

    
}