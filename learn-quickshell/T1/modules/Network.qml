import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.services

// WiFi:  String.fromCodePoint(0xF1EB)
// Wired:  String.fromCodePoint(0xF0200)

Rectangle {
    id: networkBtn

    property bool networkClick: false

    implicitHeight: 25
    implicitWidth: content.width + 6
    radius: 5
    color: networkClick ? "aqua" : networkMA.containsMouse ? "aqua" : "transparent"
    

    RowLayout {
        id: content
        anchors.centerIn: networkBtn

        Text {
            text: {
                if (!NetworkSvc.connected) return "Disconnected"
                if (NetworkSvc.isWifi) return String.fromCodePoint(0xF1EB)
                if (NetworkSvc.isWired) return String.fromCodePoint(0xF0200)
                return "Offline"
            }
            color: networkBtn.networkClick ? "black" : networkMA.containsMouse ? "black" : "white"

            font {
                family: "Ubunut Nerd Font"
                pixelSize: 13
            }
        }
        Text {
            text: NetworkSvc.ssid
            color: networkBtn.networkClick ? "black" : networkMA.containsMouse ? "black" : "grey"
            font {
                family: "Ubunut"
                pixelSize: 11
            }
        }
    }

    MouseArea {
        id: networkMA
        hoverEnabled: true
        anchors.fill: networkBtn
        onClicked: {
            networkBtn.networkClick = !networkBtn.networkClick
            NetworkSvc.setScanning(true)
        }
    }

    PopupWindow {
        id: networkPopup
        implicitHeight: 300
        implicitWidth: 300

        anchor {
            window: bar
            rect.y: bar.implicitHeight + 5
            rect.x: bar.width - width
        }

        visible: networkBtn.networkClick
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 12
            color: "black"
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 6

            Repeater {
                model: NetworkSvc.wifiNetworks
                
                Text {
                    required property var modelData
                    text: modelData.name
                }

            }

        }
    }
}