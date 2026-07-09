import QtQuick
import "../Singletons"

StateBase {
    implicitWidth: label.implicitWidth * 8
    implicitHeight: label.implicitHeight * 6

    Text {
        id: label
        anchors.centerIn: parent
        text: Time.fmt("HH:mm:ss")
        color: Theme.primary
        font.pixelSize: 14
    }
}
