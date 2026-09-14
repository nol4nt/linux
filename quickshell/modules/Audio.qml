import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.services
import qs.config

RowLayout {
    id: root
    spacing: 3

    Text {
        text: {
            if (AudioSvc.sourceMuted) return String.fromCodePoint(0xF036D)
            return String.fromCodePoint(0xF036C)
        }

        color: Theme.fg

        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSize + 3
        }
    }

    Text {
        text: {
            if (AudioSvc.muted) return String.fromCodePoint(0xF075F)
            return String.fromCodePoint(0xF057E)
        }

        color: Theme.fg

        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSize + 3
        }
    }

    Text{
        text: Math.round(AudioSvc.volume * 100) + "%"
        color: Theme.grey2
        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSizeSub
        }
    }
}
