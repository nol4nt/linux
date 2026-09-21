pragma Singleton

import Quickshell
import QtQuick

Singleton {
    property int margin: 4
    property bool clicked: false

    // Backgrounds
    readonly property color background:   "#1d1a17"
    readonly property color surface:      "#2b2722"
    readonly property color surfaceAlt:   "#312d26"
    readonly property color surface2:     "#40382f"

    // Borders
    readonly property color borderMain:   "#5a4a3a"
    readonly property color borderSubtle: '#383128'

    // Text
    readonly property color text:         '#eae2cd'
    readonly property color textMuted:    "#bdae91"
    readonly property color textDim:      "#928374"

    // Accent
    readonly property color accent:       '#77a069'
    readonly property color accentSoft:   '#3f5e40'

    // Warm highlight
    readonly property color highlight:    "#e8c88a"

    // State
    readonly property color selected:     "#8ec07c"
}
