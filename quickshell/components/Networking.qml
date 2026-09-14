import QtQuick
import Quickshell
import Quickshell.Networking

Item {
    id: root

    readonly property var device: {
        for (const device of Networking.devices.values) {
            if (device.type === DeviceType.Wifi)
                return device
        }
        return null
    }
    readonly property bool enabled: Networking.wifiEnabled
    readonly property bool hardwareEnabled: Networking.wifiHardwareEnabled
    readonly property bool connected: device?.connected ?? false
    readonly property var state: device?.state ?? null
    readonly property var networks: device?.networks ?? null
    readonly property bool known: device?.known ?? false
    readonly property var activeNetwork: {
        if (!device)
            return null
        for (const network of device.networks.values) {
            if (network.connected)
                return network
        }
        return null
    }
    readonly property string ssid: activeNetwork?.name ?? ""
    readonly property string icon: {
        if (!hardwareEnabled || !enabled)
            return String.fromCodePoint(0xF05AA)
        if (!connected)
            return String.fromCodePoint(0xF05A9)
        return String.fromCodePoint(0xF05A9)
    }

    function enable() {
        Networking.wifiEnabled = true
    }

    function disable() {
        Networking.wifiEnabled = false
    }

    function startScan() {
        if (device)
            device.scannerEnabled = true
    }

    function stopScan() {
        if (device)
            device.scannerEnabled = false
    }

    function connect(network) {
        network?.connect()
    }

    function disconnect() {
        device?.disconnect()
    }

    function forget() {
        activeNetwork?.forget()
    }
}


