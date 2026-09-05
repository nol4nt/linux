import QtQuick
import Quickshell
import Quickshell.Io


Item {
    id: wifi

    property bool enabled: false

    function refresh() { wifiState.running = true }
    function enable() { wifiEnable.running = true }
    function disable() { wifiDisable.running = true }

    Process {
        id: wifiState
        command: ["nmcli", "radio", "wifi"]
        stdout: StdioCollector {
            onStreamFinished: {
                const result = text.trim()
                wifi.enabled = result === "enabled"
            }
        }
    }

    Process {
        id: wifiEnable
        command: ["nmcli", "radio", "wifi", "on"]
        onExited: {
            wifi.refresh()
        }
    }

   Process {
        id: wifiDisable
        command: ["nmcli", "radio", "wifi", "off"]
        onExited: {
            wifi.refresh()
        }
    }
}