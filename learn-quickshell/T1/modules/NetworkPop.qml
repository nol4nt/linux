import QtQuick
import Quickshell

import qs.modules

PopupWindow {
    id: networkPopup

    property bool open: false

    visible: open

    NetworkMenu {
        id: network
    }

    onVisibleChanged: {
        if (visible)
            network.start()
        else
            network.stop()
    }

    Rectangle {
        anchors.fill: parent

        Column {
            anchors.centerIn: parent
            spacing: 12

            Text {
                text: {
                    if (network.primaryConnection === "wifi")
                        return "Wi-Fi: " +
                               network.wifiSsid +
                               " (" +
                               network.wifiSignal +
                               "%)"

                    if (network.primaryConnection === "ethernet")
                        return "Ethernet: " +
                               network.ethernetInterface

                    return "Disconnected"
                }
            }

            Text {
                text: "IP: " + network.ipAddress
            }

            Text {
                text: "Gateway: " + network.gateway
            }
        }
    }
}