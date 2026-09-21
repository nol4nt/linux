import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.config
import qs.components

PanelWindow {
    id: bar
    anchors {
        top: true
        right: true
        left: true
    }
    implicitHeight: 20
    color: Theme.background

    PopupWindow {
        id: popup

        anchor.window: bar
        anchor.rect.x: bar.width - width - 20
        anchor.rect.y: bar.height + 8

        implicitWidth: 300
        implicitHeight: 400

        visible: false

        color: "transparent"

        Rectangle {
            anchors.fill: parent
            color: Theme.background
            radius: 10
            border.color: Theme.borderMain
            border.width: 0.5

            ColumnLayout {
                spacing: 10
                anchors.margins: 10
                anchors.fill: parent

                Text {
                    text: "OUTPUT"
                    color: Theme.textDim
                    font.weight: 600
                    font.pixelSize: 11
                }

                VolSlider {}
                
                Card {
                    mainText: "Airpod Pro"
                    subText: "Headphones"
                    icon: "󰋋"
                    size: 15
                    Layout.fillWidth: true
                }
                Card {
                    mainText: "Built-In Speakers"
                    subText: "Internal Audio"
                    icon: ""
                    size: 15
                    Layout.fillWidth: true
                }
                Card {
                    mainText: "HDMI (Monitor)"
                    subText: "HDMI Audio"
                    icon: "󰍹"
                    size: 15
                    Layout.fillWidth: true
                }

                Item {}

                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    implicitWidth: parent.width 
                    implicitHeight: 1
                    color: Theme.borderSubtle
                }

                Item {}

                Text {
                    text: "INPUT"
                    color: Theme.textDim
                    font.weight: 600
                    font.pixelSize: 11
                }

                VolSlider {}
                
                Card {
                    mainText: "Built-In Microphone"
                    subText: "Internal Mic"
                    icon: ""
                    size: 15
                    Layout.fillWidth: true
                }

                Item { Layout.fillHeight: true}
            }
        }
    }
}
