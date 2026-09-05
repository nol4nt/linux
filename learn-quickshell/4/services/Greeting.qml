pragma Singleton
import Quickshell
import QtQuick

Singleton {
    id: root

    SystemClock {
        id: clock
        precision: SystemClock.Hours
    }

    readonly property string text: {
        const h = clock.hours
        if (h < 12) return "good morning"
        if (h < 18) return "good afternoon"
        return "good evening"
    }
}