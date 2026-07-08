import Quickshell
import QtQuick
import "Singletons"

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 32
    color: "transparent"

    Rectangle {
        id: pill

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter

        implicitHeight: parent.height
        implicitWidth: hovered ? 90 : 80

        property bool hovered: false
        radius: 9999
        color: Theme.background

        Behavior on implicitWidth {
            NumberAnimation {
                duration: 500
                easing.type: Easing.OutExpo
            }
        }

        Text {
            id: label
            anchors.centerIn: parent
            text: pill.hovered ? Time.timeWithSeconds : Time.time
            color: Theme.primary
            font.pixelSize: 14
            opacity: pill.hovered ? 1 : 1  // stays visible; animate on trigger instead
        }

        MouseArea {
            anchors.fill: parent
            onClicked: pill.hovered = !pill.hovered
        }

        HoverHandler {
            onHoveredChanged: pill.hovered = !pill.hovered
        }
    }
}
