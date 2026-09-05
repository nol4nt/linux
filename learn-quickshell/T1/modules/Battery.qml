import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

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
        color: root.charging ? "green" : root.level <= 15 ? "red" : root.level <= 30 ? "orange" : "white"
        font {
            family: "Ubuntu Nerd Font"
            pixelSize: 15
        }
    }
    Text {
        text: root.level + "%"
        color: "grey"
        font {
            family: "Ubuntu"
            pixelSize: 11
        }
    }
}