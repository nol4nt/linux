pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    // COLORS
    readonly property color bg: "#0b0b0c"
    readonly property color surface: "#0c0c0d"
    readonly property color surfaceContainer: "#18181a"
    readonly property color containerHigh: "#202023"
    
    readonly property color primary: "#f2f2f2"      // accent
    readonly property color ink:"#0a0a0a"           // text sitting on a white chip
    readonly property color fg:"#e8e8e8"            // normal text
    readonly property color secondary:"#9a9a9a"     // quieter text
    readonly property color subtextDim:"#77777b"    // quietest text
    readonly property color critical:"#e5646c"

    readonly property color outline: Qt.rgba(1,1,1, 0.09)
    readonly property color barTint: Qt.rgba(9/255, 9/255, 10/255, 0.78)

    // RADIUS
    readonly property int rXs: 2
    readonly property int rSm: 6
    readonly property int rMd: 10
    readonly property int rLg: 16

    // SPACING
    readonly property int s1: 4
    readonly property int s2: 8
    readonly property int s3: 12
    readonly property int s4: 16

    // LAYOUT
    readonly property int barHeight: 34
    
    // TYPOGRAPHY
    readonly property string fontSans: "Inter"
    readonly property string fontMono: "JetBrainsMono Nerd Font Propo"

    // MOTION
    readonly property int motionFast: 120           // hover, toggles
    readonly property int motionStandard: 180       // panels
    readonly property int motionSlow: 240           // big panels
    readonly property var ease: [0.2, 0, 0, 1, 1, 1]
}