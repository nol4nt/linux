import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

PopupWindow {
    id: calendarPopup

    implicitWidth: 240
    implicitHeight: 240

    color: "transparent"

    property bool opened: false

    visible: opened

    // Current month being displayed
    property date displayedDate: new Date()

    Rectangle {
        anchors.fill: parent

        radius: 12
        color: "black"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 6

            // ---------------------------------
            // Month header
            // ---------------------------------

            RowLayout {
                id: header
                Layout.fillWidth: true
                Layout.preferredHeight: 25

                Rectangle { Layout.preferredWidth: 1}

                Text {
                    Layout.fillWidth: true
                    // Layout.preferredWidth: 130

                    // horizontalAlignment: Text.AlignHCenter

                    text: Qt.formatDate(
                        calendarPopup.displayedDate,
                        "MMMM yyyy"
                    )
                    
                    font.pixelSize: 16
                    font.weight: 700
                    color: "white"
                }

                Rectangle {
                    id: prevBtn

                    Layout.preferredHeight: 20
                    Layout.preferredWidth: 20
                    
                    color: prevMA.containsMouse ? "blue" : "black"
                    radius: 5

                    Text {anchors.centerIn: parent; text: "<"; color: "white"; font.pixelSize: 16;}

                    MouseArea {
                        id: prevMA
                        anchors.fill: prevBtn
                        hoverEnabled: true
                        onClicked: {
                            var d = calendarPopup.displayedDate
                            calendarPopup.displayedDate =
                                new Date(d.getFullYear(), d.getMonth() - 1, 1)
                        }
                    }
                }

                Rectangle {
                    id: nextBtn

                    Layout.preferredHeight: 20
                    Layout.preferredWidth: 20
                    
                    color: nextMA.containsMouse ? "blue" : "black"
                    radius: 5

                    Text {anchors.centerIn: parent; text: ">"; color: "white"; font.pixelSize: 16;}

                    MouseArea {
                        id: nextMA
                        anchors.fill: nextBtn
                        hoverEnabled: true
                        onClicked: {
                            var d = calendarPopup.displayedDate
                            calendarPopup.displayedDate =
                                new Date(d.getFullYear(), d.getMonth() + 1, 1)
                        }
                    }
                }
            }

            // ---------------------------------
            // Day names
            // ---------------------------------

            GridLayout {
                Layout.fillWidth: true

                columns: 7
                rowSpacing: 2
                columnSpacing: 2

                Repeater {
                    model: [
                        "Su",
                        "M",
                        "Tu",
                        "W",
                        "Th",
                        "F",
                        "Sa"
                    ]

                    Label {
                        Layout.preferredWidth: 33
                        Layout.fillWidth: true

                        horizontalAlignment: Text.AlignHCenter
                        text: modelData
                        color: "gray"
                        font.weight: 700
                    }
                }
            }

            // ---------------------------------
            // Calendar
            // ---------------------------------

            GridLayout {
                id: calendarGrid

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: 7
                rows: 6

                rowSpacing: 2
                columnSpacing: 2

                property date firstDay:
                    new Date(
                        calendarPopup.displayedDate.getFullYear(),
                        calendarPopup.displayedDate.getMonth(),
                        1
                    )

                property int firstWeekday:
                    firstDay.getDay()

                Repeater {
                    model: 42

                    Rectangle {
                        required property int index

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 33

                        property int dayNumber:
                            index - calendarGrid.firstWeekday + 1

                        property date cellDate:
                            new Date(
                                calendarPopup.displayedDate.getFullYear(),
                                calendarPopup.displayedDate.getMonth(),
                                dayNumber
                            )

                        property bool currentMonth:
                            cellDate.getMonth() ===
                            calendarPopup.displayedDate.getMonth()

                        property bool today:
                            cellDate.getFullYear() === new Date().getFullYear()
                            && cellDate.getMonth() === new Date().getMonth()
                            && cellDate.getDate() === new Date().getDate()

                        color: "black"

                        Text {
                            anchors.centerIn: parent

                            text: parent.cellDate.getDate()
                            font.bold: parent.today
                            color: {
                                if (parent.today) return "red"
                                if (parent.currentMonth) return "white"
                                return "gray"
                            }
                        }

                        MouseArea {
                            id: mouse

                            anchors.fill: parent
                            hoverEnabled: true

                            onClicked: {
                                calendarPopup.displayedDate =
                                    parent.cellDate
                            }
                        }
                    }
                }
            }
        }
    }
}
