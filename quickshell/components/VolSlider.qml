import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.config

RowLayout {
    id: sliderBlock
    property int position: 72

    Layout.leftMargin: 5
    Layout.rightMargin: 5

    Text {
        Layout.alignment: Qt.AlignVCenter
        text: ""
        color: Theme.text
        font.pixelSize: 20
    }
    Slider {
        id: volumeSlider

        from: 0
        to: 100
        value: sliderBlock.position

        Layout.alignment: Qt.AlignVCenter
        Layout.fillWidth: true

        onMoved: {
            sliderBlock.position = value
        }

        background: Rectangle {
            // background bar
            x: volumeSlider.leftPadding
            implicitWidth: volumeSlider.availableWidth
            implicitHeight: 6

            radius: height/2
            color: Theme.surface2

            // colored bar
            Rectangle {
                width: volumeSlider.visualPosition * parent.width
                height: parent.height
                radius: height/2
                color: Theme.accent
            }
        }
        handle: Rectangle {
            color: "transparent"
        }
    }
    Text {
        Layout.alignment: Qt.AlignVCenter
        text: sliderBlock.position
        color: Theme.text
        font.pixelSize: 12
    }
}
