import QtQuick
import QtQuick.Layouts
import Quickshell

import qs.components

PanelWindow {
    anchors {right: true; top: true; bottom: true;}
    implicitWidth: 200
    color: "black"

    Item {
        Wifi { id: wifi }

        Component.onCompleted: {wifi.refresh()}
        
        Column {
            spacing: 10
            anchors {
                top: parent.top
                left: parent.left
                topMargin: 10
                leftMargin: 5
            }

            RowLayout {
                Text {
                    text: "Wifi"
                    color: "white"
                    font.pixelSize: 15
                }
                // TOGGLE
                Toggle {
                    toggle: wifi.enabled
                    implicitHeight: 20
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (wifi.enabled) 
                                wifi.disable()
                            else
                                wifi.enable()
                        }
                    }
                }
            }

        }
    }
}

