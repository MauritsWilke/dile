import QtQuick
import "../Singletons"

StateBase {
    implicitWidth: label.implicitWidth + 24
    implicitHeight: label.implicitHeight + 16

    Text {
        id: label
        anchors.centerIn: parent
        text: "Charging"
        color: Theme.primary
        font.pixelSize: 14
    }
}
