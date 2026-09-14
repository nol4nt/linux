import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

import qs.config

RowLayout {
    id: root
    spacing: 3

    property var battery: UPower.displayDevice
    property bool charging: battery.state === UPowerDeviceState.Charging
    readonly property int level: Math.round(battery.percentage * 100)
    readonly property string icon: {
        if (charging) return String.fromCodePoint(0xF0084)
        if (level >= 100) return String.fromCodePoint(0xF0079)
        if (level < 10) return String.fromCodePoint(0xF0083)
        return String.fromCodePoint(0xF007A + (Math.floor(level/10)-1))
    }

    Text {
        text: icon
        Layout.alignment: Qt.AlignVCenter
        color: root.charging ? Theme.green : root.level <= 15 ? Theme.red : root.level <= 30 ? Theme.orange : Theme.fg
        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSize + 3
        }
    }
    Text {
        text: root.level + "%"
        Layout.alignment: Qt.AlignVCenter
        color: Theme.grey2
        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSizeSub
        }
    }
}