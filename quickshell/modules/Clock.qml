import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.components
import qs.services

ClickableBox {
    id: root
    content: Time.time

    Calendar2 {
        anchor {
            window: bar
            rect.x: bar.width/2 - implicitWidth/2
            rect.y: bar.implicitHeight + 5
        }
        opened: root.clicked
    }
}