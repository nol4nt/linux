import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

import qs.config

PopupWindow {
    id: root

    implicitWidth: viewMode === "year" ? 700 : 280
    implicitHeight: viewMode === "year" ? 700 : 310

    color: "transparent"

    property bool opened: false
    visible: opened

    // "month" or "year"
    property string viewMode: "year"

    // The year/month currently being browsed.
    property date displayedDate: new Date()

    readonly property date todayDate: new Date()

    function isSameDay(a, b) {
        return a.getFullYear() === b.getFullYear()
            && a.getMonth() === b.getMonth()
            && a.getDate() === b.getDate()
    }

    function isSameMonth(a, b) {
        return a.getFullYear() === b.getFullYear()
            && a.getMonth() === b.getMonth()
    }

    function goToday() {
        root.displayedDate = new Date()
    }

    function previous() {
        var d = root.displayedDate

        if (root.viewMode === "year") {
            root.displayedDate =
                new Date(d.getFullYear() - 1, d.getMonth(), 1)
        } else {
            root.displayedDate =
                new Date(d.getFullYear(), d.getMonth() - 1, 1)
        }
    }

    function next() {
        var d = root.displayedDate

        if (root.viewMode === "year") {
            root.displayedDate =
                new Date(d.getFullYear() + 1, d.getMonth(), 1)
        } else {
            root.displayedDate =
                new Date(d.getFullYear(), d.getMonth() + 1, 1)
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: 14
        color: Theme.bg0

        border.width: 1
        border.color: Qt.rgba(1, 1, 1, 0.05)

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 8

            // =========================================================
            // Header
            // =========================================================

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 28
                spacing: 5

                Rectangle {
                    Layout.preferredWidth: 28
                    Layout.preferredHeight: 26

                    radius: 6
                    color: prevMA.containsMouse
                           ? Theme.bg3
                           : "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "‹"
                        color: Theme.fg
                        font.pixelSize: 22
                        font.weight: Font.DemiBold
                    }

                    MouseArea {
                        id: prevMA
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.previous()
                    }
                }

                Text {
                    Layout.fillWidth: true

                    text: root.viewMode === "year"
                          ? root.displayedDate.getFullYear()
                          : Qt.formatDate(
                                root.displayedDate,
                                "MMMM yyyy"
                            )

                    horizontalAlignment: Text.AlignHCenter

                    color: Theme.fg
                    font.pixelSize: root.viewMode === "year" ? 17 : 16
                    font.weight: Font.Bold
                }

                Rectangle {
                    Layout.preferredWidth: 28
                    Layout.preferredHeight: 26

                    radius: 6
                    color: nextMA.containsMouse
                           ? Theme.bg3
                           : "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "›"
                        color: Theme.fg
                        font.pixelSize: 22
                        font.weight: Font.DemiBold
                    }

                    MouseArea {
                        id: nextMA
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.next()
                    }
                }
            }

            // =========================================================
            // YEAR VIEW
            //
            // Similar to Waybar's:
            //     mode: year
            //     mode-mon-col: 3
            // =========================================================

            GridLayout {
                id: yearGrid

                visible: root.viewMode === "year"

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: 3
                rows: 4

                rowSpacing: 5
                columnSpacing: 5

                Repeater {
                    model: 12

                    Item {
                        required property int index

                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        property int month:
                            index

                        property date monthDate:
                            new Date(
                                root.displayedDate.getFullYear(),
                                month,
                                1
                            )

                        property bool isCurrentMonth:
                            root.isSameMonth(
                                monthDate,
                                root.todayDate
                            )

                        Rectangle {
                            anchors.fill: parent

                            radius: 8

                            color: {
                                if (isCurrentMonth)
                                    return Qt.rgba(
                                        Theme.green.r,
                                        Theme.green.g,
                                        Theme.green.b,
                                        0.10
                                    )

                                return "transparent"
                            }

                            border.width:
                                isCurrentMonth ? 1 : 0

                            border.color:
                                Qt.rgba(
                                    Theme.green.r,
                                    Theme.green.g,
                                    Theme.green.b,
                                    0.30
                                )

                            // -------------------------------------------------
                            // Mini month
                            // -------------------------------------------------

                            Column {
                                anchors.fill: parent
                                anchors.margins: 5
                                spacing: 5

                                Text {
                                    width: parent.width

                                    text: Qt.formatDate(
                                        monthDate,
                                        "MMM"
                                    )

                                    horizontalAlignment:
                                        Text.AlignHCenter

                                    color:
                                        isCurrentMonth
                                        ? Theme.green
                                        : Theme.fg

                                    font.pixelSize: 12
                                    font.weight: Font.Bold
                                }

                                // Weekday labels
                                Row {
                                    width: parent.width
                                    height: 12

                                    Repeater {
                                        model: [
                                            "M", "T", "W",
                                            "T", "F", "S", "S"
                                        ]

                                        Text {
                                            required property string modelData

                                            width:
                                                parent.width / 7

                                            text: modelData

                                            horizontalAlignment:
                                                Text.AlignHCenter

                                            color: Theme.grey1
                                            font.pixelSize: 10
                                            font.weight: Font.Bold
                                        }
                                    }
                                }

                                // -------------------------------------------------
                                // Days
                                // -------------------------------------------------

                                Grid {
                                    width: parent.width
                                    height: parent.height
                                           - 30

                                    columns: 7
                                    rows: 6

                                    Repeater {
                                        model: 42

                                        Item {
                                            required property int index

                                            width:
                                                parent.width / 7

                                            height:
                                                parent.height / 6

                                            property int firstWeekday:
                                                (
                                                    new Date(
                                                        monthDate.getFullYear(),
                                                        monthDate.getMonth(),
                                                        1
                                                    ).getDay() + 6
                                                ) % 7

                                            property int dayNumber:
                                                index - firstWeekday + 1

                                            property date cellDate:
                                                new Date(
                                                    monthDate.getFullYear(),
                                                    monthDate.getMonth(),
                                                    dayNumber
                                                )

                                            property bool inMonth:
                                                cellDate.getMonth()
                                                === monthDate.getMonth()

                                            property bool isToday:
                                                root.isSameDay(
                                                    cellDate,
                                                    root.todayDate
                                                )

                                            Rectangle {
                                                anchors.centerIn: parent

                                                width:
                                                    Math.min(
                                                        parent.width - 2,
                                                        parent.height - 2
                                                    )

                                                height: width
                                                radius: width / 2

                                                color:
                                                    isToday
                                                    ? Theme.red
                                                    : "transparent"

                                                opacity:
                                                    inMonth ? 1 : 0

                                                Text {
                                                    anchors.centerIn: parent

                                                    text:
                                                        cellDate.getDate()

                                                    color:
                                                        isToday
                                                        ? Theme.bg0
                                                        : Theme.fg

                                                    font.pixelSize: 10
                                                    font.bold:
                                                        isToday
                                                }

                                                MouseArea {
                                                    anchors.fill: parent

                                                    hoverEnabled: true
                                                    cursorShape:
                                                        Qt.PointingHandCursor

                                                    onClicked: {
                                                        if (!inMonth)
                                                            return

                                                        root.displayedDate =
                                                            cellDate

                                                        root.viewMode =
                                                            "month"
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                z: -1

                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor

                                onClicked: {
                                    root.displayedDate =
                                        new Date(
                                            root.displayedDate.getFullYear(),
                                            month,
                                            1
                                        )

                                    root.viewMode = "month"
                                }
                            }
                        }
                    }
                }
            }

            // =========================================================
            // MONTH VIEW
            // =========================================================

            ColumnLayout {
                visible: root.viewMode === "month"

                Layout.fillWidth: true
                Layout.fillHeight: true

                spacing: 5

                // Weekday names
                GridLayout {
                    Layout.fillWidth: true

                    columns: 7
                    rowSpacing: 2
                    columnSpacing: 2

                    Repeater {
                        model: [
                            "M", "Tu", "W",
                            "Th", "F", "Sa", "Su"
                        ]

                        Label {
                            required property string modelData

                            Layout.fillWidth: true

                            horizontalAlignment:
                                Text.AlignHCenter

                            text: modelData

                            color: Theme.green
                            font.pixelSize: 11
                            font.weight: Font.Bold
                        }
                    }
                }

                // Calendar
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
                            root.displayedDate.getFullYear(),
                            root.displayedDate.getMonth(),
                            1
                        )

                    // Convert JS Sunday=0 to
                    // Monday=0.
                    property int firstWeekday:
                        (firstDay.getDay() + 6) % 7

                    Repeater {
                        model: 42

                        Rectangle {
                            required property int index

                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            radius: 6

                            property int dayNumber:
                                index -
                                calendarGrid.firstWeekday +
                                1

                            property date cellDate:
                                new Date(
                                    root.displayedDate.getFullYear(),
                                    root.displayedDate.getMonth(),
                                    dayNumber
                                )

                            property bool currentMonth:
                                cellDate.getMonth()
                                === root.displayedDate.getMonth()

                            property bool today:
                                root.isSameDay(
                                    cellDate,
                                    root.todayDate
                                )

                            color: {
                                if (today)
                                    return Theme.red

                                if (
                                    currentMonth &&
                                    mouse.containsMouse
                                )
                                    return Qt.rgba(
                                        Theme.green.r,
                                        Theme.green.g,
                                        Theme.green.b,
                                        0.15
                                    )

                                return "transparent"
                            }

                            Text {
                                anchors.centerIn: parent

                                text:
                                    cellDate.getDate()

                                color: {
                                    if (today)
                                        return Theme.bg0

                                    if (currentMonth)
                                        return Theme.fg

                                    return Theme.grey1
                                }

                                font.pixelSize: 11
                                font.bold: today
                            }

                            MouseArea {
                                id: mouse

                                anchors.fill: parent

                                hoverEnabled: true
                                cursorShape:
                                    Qt.PointingHandCursor

                                onClicked: {
                                    if (!currentMonth) {
                                        root.displayedDate =
                                            new Date(
                                                cellDate.getFullYear(),
                                                cellDate.getMonth(),
                                                1
                                            )
                                    } else {
                                        root.displayedDate =
                                            cellDate
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // =========================================================
            // Footer
            // =========================================================

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 24

                spacing: 5

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 22

                    radius: 6

                    color:
                        todayMA.containsMouse
                        ? Theme.bg3
                        : "transparent"

                    border.width: 1
                    border.color:
                        Qt.rgba(1, 1, 1, 0.08)

                    Text {
                        anchors.centerIn: parent

                        text: "Today"

                        color: Theme.fg
                        font.pixelSize: 10
                        font.weight: Font.DemiBold
                    }

                    MouseArea {
                        id: todayMA

                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape:
                            Qt.PointingHandCursor

                        onClicked: root.goToday()
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 22

                    radius: 6

                    color:
                        modeMA.containsMouse
                        ? Theme.bg3
                        : "transparent"

                    border.width: 1
                    border.color:
                        Qt.rgba(1, 1, 1, 0.08)

                    Text {
                        anchors.centerIn: parent

                        text:
                            root.viewMode === "year"
                            ? "Month"
                            : "Year"

                        color: Theme.fg
                        font.pixelSize: 10
                        font.weight: Font.DemiBold
                    }

                    MouseArea {
                        id: modeMA

                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape:
                            Qt.PointingHandCursor

                        onClicked: {
                            root.viewMode =
                                root.viewMode === "year"
                                ? "month"
                                : "year"
                        }
                    }
                }
            }
        }
    }
}
