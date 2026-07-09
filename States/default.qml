import QtQuick
import "../Singletons"

StateBase {
    implicitWidth: label.implicitWidth + 32
    implicitHeight: label.implicitHeight + 16

    Text {
        id: label
        anchors.centerIn: parent
        text: Time.fmt("HH:mm")
        color: Theme.primary
        font.pixelSize: 14
    }
}
