import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../Singletons"

StateBase {
    id: root
    implicitWidth: layout.implicitWidth + 24 + 48
    implicitHeight: layout.implicitHeight + 16

    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12

        Text {
            id: label
            Layout.alignment: Qt.AlignVCenter | Qt.AlignLeft
            text: "Charging"
            font {
                bold: true
            }
            color: Theme.primary
            font.pixelSize: 14
        }

        Item {
            Layout.fillWidth: true
        }

        Text {
            id: icon
            Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
            text: Math.round(UPower.displayDevice.percentage * 100) + "%"
            color: Theme.primary
            font.pixelSize: 14
        }
    }
}
