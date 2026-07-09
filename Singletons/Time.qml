pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    function fmt(fmt) {
        return Qt.formatDateTime(clock.date, fmt);
    }
}
