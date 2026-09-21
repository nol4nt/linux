import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: root
    property int curve: 10
    property int margin: 5
    property int size: 14 // represents the main text font size
    property string icon: "S"
    property string mainText: "maintext"
    property string subText: "subtext"
    property bool clicked: false
    property bool carrot: false

    color: Theme.surface
    border.color: root.clicked ? Theme.accent : Theme.borderSubtle
    border.width: 0.5

    radius: curve
    implicitHeight: content.implicitHeight + root.margin*2
    implicitWidth: container.implicitWidth + root.margin*2

    RowLayout {
        id: container
        anchors.fill: parent
        anchors.leftMargin: root.margin
        anchors.rightMargin: root.margin
        spacing: root.margin

        // ICON
        Rectangle {
            width: height
            radius: root.curve
            height: content.implicitHeight

            color: root.clicked ? Theme.accentSoft : Theme.surface2

            Text {
                anchors.centerIn: parent
                text: root.icon
                font.pixelSize: root.size * 1.25
                font.weight: 800
                color: root.clicked ? Theme.selected : Theme.textMuted
            }
        }
        Rectangle {
            Layout.fillWidth: true
            width: content.implicitWidth
            height: content.implicitHeight
            color: "transparent"
            ColumnLayout {
                id: content
                spacing: 1
                anchors.fill: parent
                Text {
                    text: root.mainText
                    color: Theme.text
                    font.pixelSize: root.size
                }
                Text {
                    text: root.subText
                    color: Theme.textMuted
                    font.pixelSize: root.size * 0.75
                }
            }
        }
        Rectangle {
            Layout.preferredWidth: 30
            Layout.preferredHeight: 30
            height: content.implicitHeight
            color: Theme.surface
            Text {
                anchors.centerIn: parent
                text: root.clicked ? "" : ">"
                color: root.clicked ? Theme.selected : Theme.textMuted
                font.pixelSize: root.size
            }
            MouseArea {
                id: carrotMa
                anchors.fill: parent
                hoverEnabled: true
                onClicked: root.carrot = !root.carrot
            }
        }
    }
    MouseArea {
        id: ma
        anchors.fill: parent
        onClicked: root.clicked = !root.clicked
    }
}
