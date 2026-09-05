import QtQuick
import Quickshell

Item {
    id: root

    // --------------------------------------------------------
    // Public state
    // --------------------------------------------------------

    property bool active: false

    property bool wifiConnected: false
    property bool ethernetConnected: false
    property bool vpnConnected: false

    property string wifiInterface: ""
    property string wifiSsid: ""
    property int wifiSignal: 0

    property string ethernetInterface: ""

    property string ipAddress: ""
    property string gateway: ""

    property string primaryConnection: "none"

    // --------------------------------------------------------
    // Start / stop
    // --------------------------------------------------------

    function start() {
        if (active)
            return

        active = true

        refresh()
        timer.start()
    }

    function stop() {
        active = false

        timer.stop()

        // The popup will call start/stop on open/close
        if (deviceProcess.running) deviceProcess.running = false
        if (wifiProcess.running)   wifiProcess.running = false
        if (ipProcess.running)     ipProcess.running = false
    }

    // --------------------------------------------------------
    // Refresh
    // --------------------------------------------------------

    function refresh() {
        if (!active)
            return

        if (!deviceProcess.running) deviceProcess.running = true
        if (!wifiProcess.running)   wifiProcess.running = true
        if (!ipProcess.running)     ipProcess.running = true
    }

    // --------------------------------------------------------
    // Device state
    // --------------------------------------------------------

    Process {
        id: deviceProcess

        command: [
            "nmcli",
            "-t",
            "-e", "no",
            "-f", "DEVICE,TYPE,STATE,CONNECTION",
            "device"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                parseDevices(text)
            }
        }
    }

    function parseDevices(output) {
        wifiConnected = false
        ethernetConnected = false
        vpnConnected = false

        wifiInterface = ""
        ethernetInterface = ""

        const lines = output.trim().split("\n")

        for (const line of lines) {
            if (!line)
                continue

            const parts = line.split(":")

            if (parts.length < 4)
                continue

            const device = parts[0]
            const type = parts[1]
            const state = parts[2]

            if (state !== "connected")
                continue

            if (type === "wifi") {
                wifiConnected = true
                wifiInterface = device
            }

            else if (type === "ethernet") {
                ethernetConnected = true
                ethernetInterface = device
            }

            else if (type === "vpn") {
                vpnConnected = true
            }
        }

        if (wifiConnected)
            primaryConnection = "wifi"
        else if (ethernetConnected)
            primaryConnection = "ethernet"
        else if (vpnConnected)
            primaryConnection = "vpn"
        else
            primaryConnection = "none"
    }

    // --------------------------------------------------------
    // Wi-Fi
    // --------------------------------------------------------

    Process {
        id: wifiProcess

        command: [
            "nmcli",
            "-t",
            "-e", "no",
            "-f", "IN-USE,SSID,SIGNAL",
            "device",
            "wifi"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                parseWifi(text)
            }
        }
    }

    function parseWifi(output) {
        wifiSsid = ""
        wifiSignal = 0

        const lines = output.trim().split("\n")

        for (const line of lines) {
            if (!line)
                continue

            const parts = line.split(":")

            if (parts.length < 3)
                continue

            if (parts[0] === "*") {
                wifiSsid = parts[1]
                wifiSignal = parseInt(parts[2])
                break
            }
        }
    }

    // --------------------------------------------------------
    // IP / Gateway
    // --------------------------------------------------------

    Process {
        id: ipProcess

        command: [
            "nmcli",
            "-t",
            "-e", "no",
            "-f", "IP4.ADDRESS,IP4.GATEWAY",
            "device",
            "show"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                parseIp(text)
            }
        }
    }

    function parseIp(output) {
        ipAddress = ""
        gateway = ""

        const lines = output.trim().split("\n")

        for (const line of lines) {

            if (line.startsWith("IP4.ADDRESS")) {
                const parts = line.split(":")

                if (parts.length >= 2)
                    ipAddress = parts[1].split("/")[0]
            }

            else if (line.startsWith("IP4.GATEWAY")) {
                const parts = line.split(":")

                if (parts.length >= 2)
                    gateway = parts[1]
            }
        }
    }

    // --------------------------------------------------------
    // Polling
    // --------------------------------------------------------

    Timer {
        id: timer

        interval: 2000
        repeat: true
        running: false

        onTriggered: root.refresh()
    }
}