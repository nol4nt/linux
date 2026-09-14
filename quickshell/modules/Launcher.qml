import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.LocalStorage
import Quickshell
import Quickshell.Widgets

import qs.config

PanelWindow {
    id: launcher
    // title: "qs-launcher"
    visible: false
    // flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    color: Qt.rgba(255, 255, 255, 0.3)
    // width: 560
    // height: 360

    // Don't reserve space on the screen for the launcher
    exclusiveZone: 0
    aboveWindows: true
    focusable: true

    // Put the launcher above normal windows
    // WlrLayershell.layer: WlrLayer.Overlay

    // Center the launcher
    anchors {
        top: true
        bottom: true
        right: true
        left: true
    }

    property string query: ""
    property bool opened: false

    function launchSelected() {
        if (list.currentItem && list.currentItem.modelData) {
            list.currentItem.modelData.execute();
            launcher.close();
        }
    }

    function open() {
        launcher.opened = true
        launcher.visible = true
        input.text = ""
        launcher.query = ""
        input.forceActiveFocus()
    }

    function close() {
        launcher.opened = false
        launcher.visible = false
    }

    function toggle() {
        if (launcher.opened)
            launcher.close()
        else
            launcher.open()
    }

    Rectangle {
        width: 560
        height: 360
        anchors.centerIn: parent
        color: Theme.bg0
        radius: 10

        ColumnLayout {
            anchors.fill: parent
            spacing: 8

            RowLayout {
                // ICON TO THE LEFT OF THE TEXT FIELD
                // IconImage {
                //     Layout.leftMargin: 10
                //     source: Quickshell.iconPath("nix-snowflake", true)
                //     Layout.preferredWidth: 25
                //     Layout.preferredHeight: 25
                // }

                TextField {
                    id: input
                    Layout.fillWidth: true
                    placeholderText: "Run..."
                    font.pixelSize: 18
                    color: Theme.fg
                    focus: true

                    padding: 15

                    onTextChanged: {
                        launcher.query = text;
                        // reset selection to first item of the filtered list
                        list.currentIndex = filtered.values.length > 0 ? 0 : -1;
                    }

                    background: Rectangle {
                        border.width: 0
                        color: "transparent"
                    }

                    // Quit
                    Keys.onEscapePressed: launcher.close()
                }
            }

            // Filtered model: only items matching the query
            ScriptModel {
                id: filtered
                values: {
                    const allEntries = [...DesktopEntries.applications.values]
                        .filter(d => d.name)
                        .sort((a, b) => a.name.localeCompare(b.name))
                    const q = launcher.query.trim()
                    if (q === "") return allEntries
                    return allEntries.filter(d => {
                        const name       = (d.name       || "").toLowerCase()
                        const comment    = (d.comment    || "").toLowerCase()
                        const keywords   = (d.keywords   || []).join(" ").toLowerCase()
                        const categories = (d.categories || []).join(" ").toLowerCase()
                        return name.includes(q) || comment.includes(q) || keywords.includes(q) || categories.includes(q)
                    })
                
                }
            }

            ListView {
                id: list
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: filtered.values
                currentIndex: filtered.values.length > 0 ? 0 : -1
                keyNavigationWraps: true
                preferredHighlightBegin: 0
                preferredHighlightEnd: height
                highlightRangeMode: ListView.ApplyRange
                highlightMoveDuration: 80
                highlight: Rectangle {
                    radius: 4
                    opacity: 0.45
                    color: input.palette.highlight
                }

                delegate: Item {
                    id: entry
                    required property var modelData
                    required property int index
                    width: ListView.view.width
                    height: 36

                    MouseArea {
                        anchors.fill: parent
                        onClicked: list.currentIndex = entry.index
                        onDoubleClicked: launcher.launchSelected()
                    }

                    Row {
                        anchors.fill: parent
                        anchors.margins: 8
                        spacing: 10

                        // APPPLICATION IMAGE
                        // IconImage {
                        //     source: Quickshell.iconPath(modelData.icon, true)
                        //     width: 23
                        //     height: 23
                        // }
                        Text {
                            id: label
                            color: "white"
                            text: modelData.name
                            font.pointSize: 13
                            elide: Text.ElideRight
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                // Enter also works while ListView has focus
                Keys.onReturnPressed: launcher.launchSelected()
            }
        }
    }
}