import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.config

ClickableBox {
    id: root
    Networking { id: net }
    content: net.icon
    subcontent: net.ssid

    PopupWindow {
        id: popup
        visible: root.clicked
        implicitHeight: 500
        implicitWidth: 300
        color: "transparent"

        anchor {
            window: bar
            rect.x: bar.width - implicitWidth - 5
            rect.y: bar.implicitHeight + 5
        }

        onVisibleChanged: {
            if (root.clicked) {
                net.startScan()
            }
            if (!root.clicked) {
                net.stopScan()
            }
        }

        Rectangle {
            anchors.fill: parent
            radius: 10
            color: Theme.bg0

            ColumnLayout {
                anchors.fill: parent 
                anchors.margins: 10
                spacing: 10

                Row {
                    Layout.fillWidth: true
                    spacing: 10

                    Rectangle {
                        Text {
                            text:"Wifi"
                            anchors.centerIn: parent
                            color: net.enabled ? Theme.bg0 : Theme.fg
                        }
                        color: net.enabled ? Theme.green : "Transparent"
                        border {
                            color: net.enabled ? "transparent" : Theme.fg
                            width: 1
                        }
                        radius: 10
                        implicitHeight: 33
                        implicitWidth: parent.width/2 -5
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (net.enabled) {
                                    net.disable()
                                } else if (!net.enabled) {
                                    net.enable()
                                }
                            }                            
                        }
                    }
                    
                    Rectangle {
                        Text {text:"VPN";anchors.centerIn: parent; color: Theme.fg}
                        border { color: Theme.fg; width: 1}
                        radius: 10
                        implicitHeight: 33
                        implicitWidth: parent.width/2 - 5
                        color: "transparent"
                    }
                }
        
                ListView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    anchors.margins: 10
                    model: net.networks
                    delegate: Rectangle {
                        required property var modelData
                        width: ListView.view.width
                        height: popupcontent.height + 10
                        color: modelData.connected ? Theme.green : ma.containsMouse ? Theme.bg3 : "transparent"
                        radius: 3
                        Text {
                            id: popupcontent
                            anchors.left: parent.left
                            anchors.leftMargin: 5
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.name
                            color: modelData.connected ? Theme.bg0 : modelData.known ? Theme.blue : Theme.fg
                        }
                  
                        MouseArea {
                            id: ma
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                modelData.connect()
                            }
                        }
                    }
                }
            }
        }
    }
}