import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.services

RowLayout {
    id: root
    spacing: 3

    Text {
        text: {
            if (AudioSvc.sourceMuted) return String.fromCodePoint(0xF036D)
            return String.fromCodePoint(0xF036C)
        }

        color: "white"

        font {
            family: "Ubuntu Nerd Font"
            pixelSize: 15
        }
    }

    Text {
        text: {
            if (AudioSvc.muted) return String.fromCodePoint(0xF075F)
            return String.fromCodePoint(0xF057E)
        }

        color: "white"

        font {
            family: "Ubuntu Nerd Font"
            pixelSize: 15
        }
    }

    Text{
        text: Math.round(AudioSvc.volume * 100) + "%"
        color: "grey"
        font {
            family: "Ubuntu"
            pixelSize: 11
        }
    }
}
