import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Bluetooth

Item {
    id: root

    property var adapter: Bluetooth.defaultAdapter
    property bool popupOpen: false

    implicitWidth: button.width
    implicitHeight: button.height

    // Connected devices across the default adapter.
    property var connectedDevices: {
        var result = [];

        if (!adapter)
            return result;

        for (var i = 0; i < adapter.devices.count; ++i) {
            var device = adapter.devices.get(i);

            if (device.connected)
                result.push(device);
        }

        return result;
    }

    // ------------------------------------------------------------
    // Button
    // ------------------------------------------------------------

    Rectangle {
        id: button

        width: 42
        height: 32
        radius: 8

        color: mouse.containsMouse
            ? "#303030"
            : "transparent"

        Text {
            anchors.centerIn: parent

            text: {
                if (!root.adapter || !root.adapter.enabled)
                    return "󰂲";

                if (root.connectedDevices.length > 0)
                    return "󰂱";

                return "󰂯";
            }

            font.family: "Symbols Nerd Font"
            font.pixelSize: 18

            color: root.adapter && root.adapter.enabled
                ? "#ffffff"
                : "#666666"
        }

        MouseArea {
            id: mouse

            anchors.fill: parent
            hoverEnabled: true

            onClicked: root.popupOpen = !root.popupOpen
        }
    }

    // ------------------------------------------------------------
    // Popup
    // ------------------------------------------------------------

    PopupWindow {
        id: popup

        anchor.window: root.QsWindow.window

        anchor.rect.x: root.width / 2 - width / 2
        anchor.rect.y: root.height + 6

        width: 340
        height: Math.min(500, content.implicitHeight + 24)

        visible: root.popupOpen
        color: "transparent"

        Rectangle {
            anchors.fill: parent

            radius: 12
            color: "#181818"
            border.color: "#303030"
            border.width: 1

            Column {
                id: content

                anchors {
                    left: parent.left
                    right: parent.right
                    top: parent.top

                    margins: 12
                }

                spacing: 8

                // Header
                Row {
                    width: parent.width
                    height: 38

                    Text {
                        anchors.verticalCenter: parent.verticalCenter

                        text: "Bluetooth"
                        color: "#ffffff"

                        font.pixelSize: 16
                        font.bold: true
                    }

                    Item {
                        width: parent.width - 100
                        height: 1
                    }

                    Switch {
                        anchors.verticalCenter: parent.verticalCenter

                        checked: root.adapter
                            ? root.adapter.enabled
                            : false

                        onClicked: {
                            if (root.adapter)
                                root.adapter.enabled = checked;
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1

                    color: "#303030"
                }

                // No adapter
                Text {
                    visible: !root.adapter

                    width: parent.width

                    text: "No Bluetooth adapter found"
                    color: "#888888"

                    horizontalAlignment: Text.AlignHCenter
                    padding: 20
                }

                // Devices
                Repeater {
                    model: root.adapter
                        ? root.adapter.devices
                        : null

                    delegate: Rectangle {
                        required property var modelData

                        width: content.width
                        height: 58

                        radius: 8

                        color: deviceMouse.containsMouse
                            ? "#292929"
                            : "#222222"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10

                            spacing: 10

                            // Device icon
                            Image {
                                width: 32
                                height: 32

                                anchors.verticalCenter: parent.verticalCenter

                                source: modelData.icon
                                    ? Quickshell.iconPath(modelData.icon)
                                    : ""

                                fillMode: Image.PreserveAspectFit
                            }

                            Column {
                                width: parent.width - 110
                                anchors.verticalCenter: parent.verticalCenter

                                spacing: 2

                                Text {
                                    width: parent.width

                                    text: modelData.name || "Unknown device"

                                    color: "#ffffff"

                                    font.pixelSize: 14
                                    elide: Text.ElideRight
                                }

                                Text {
                                    text: {
                                        if (modelData.connected)
                                            return modelData.batteryAvailable
                                                ? "Connected · " +
                                                  Math.round(modelData.battery * 100) +
                                                  "%"
                                                : "Connected";

                                        if (modelData.pairing)
                                            return "Pairing…";

                                        if (modelData.paired)
                                            return "Paired";

                                        return "Available";
                                    }

                                    color: modelData.connected
                                        ? "#8bd5ca"
                                        : "#888888"

                                    font.pixelSize: 11
                                }
                            }

                            Rectangle {
                                width: 54
                                height: 30

                                anchors.verticalCenter: parent.verticalCenter

                                radius: 7

                                color: modelData.connected
                                    ? "#c94f4f"
                                    : "#3b82f6"

                                Text {
                                    anchors.centerIn: parent

                                    text: modelData.connected
                                        ? "Off"
                                        : "Connect"

                                    color: "#ffffff"
                                    font.pixelSize: 11
                                }

                                MouseArea {
                                    id: deviceMouse

                                    anchors.fill: parent

                                    hoverEnabled: true

                                    onClicked: {
                                        if (modelData.connected)
                                            modelData.disconnect();
                                        else if (modelData.paired)
                                            modelData.connect();
                                        else
                                            modelData.pair();
                                    }
                                }
                            }
                        }
                    }
                }

                // Empty state
                Text {
                    visible: root.adapter &&
                             root.adapter.devices.count === 0

                    width: parent.width

                    text: "No devices found"
                    color: "#777777"

                    horizontalAlignment: Text.AlignHCenter

                    padding: 20
                }

                // Scan button
                Rectangle {
                    width: parent.width
                    height: 36

                    radius: 8

                    color: "#292929"

                    Text {
                        anchors.centerIn: parent

                        text: root.adapter && root.adapter.discovering
                            ? "Scanning…"
                            : "Scan for devices"

                        color: "#dddddd"
                        font.pixelSize: 12
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            if (root.adapter)
                                root.adapter.discovering =
                                    !root.adapter.discovering;
                        }
                    }
                }
            }
        }
    }
}
