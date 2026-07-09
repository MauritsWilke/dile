import QtQuick
import Quickshell.Services.UPower
import "Singletons"

/**
 * Will handle all the smooth morphing
 */
Item {
    id: root

    property string variant: "default"
    readonly property var registry: ({
            default: "States/default.qml",
            seconds: "States/seconds.qml",
            charging: "States/charging.qml"
        })

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.top: parent.top

    implicitWidth: pill.implicitWidth
    implicitHeight: pill.implicitHeight
    width: implicitWidth
    height: implicitHeight

    /**
     * Sets the variant visible in the pill
     * @param {string} variant - The variant to change to
     */
    function loadVariant(variant) {
        root.variant = variant;
        loader.source = root.registry[root.variant];
    }

    Connections {
        target: UPower
        function onOnBatteryChanged() {
            if (UPower.onBattery)
                return;
            root.loadVariant("charging");
            collapseTimer.restart();
        }
    }

    Timer {
        id: collapseTimer
        interval: 3000
        repeat: false
        onTriggered: root.loadVariant("default")
    }

    Rectangle {
        id: pill
        color: Theme.background
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.top
        anchors.fill: parent

        implicitWidth: loader.implicitWidth
        implicitHeight: loader.implicitHeight

        radius: 16
        anchors.topMargin: 8

        // Behavior vs transition?
        Behavior on implicitWidth {
            NumberAnimation {
                duration: 500
                easing.type: Easing.OutExpo
            }
        }

        Behavior on implicitHeight {
            NumberAnimation {
                duration: 500
                easing.type: Easing.OutExpo
            }
        }

        Loader {
            id: loader
            anchors.centerIn: parent

            source: root.registry["default"]
            onStatusChanged: {
                if (status === Loader.Error) {
                    console.log("Errors:", JSON.stringify(sourceComponent.errorString()));
                }
            }
            onLoaded: console.log("loaded, size:", width, height)
        }
    }
}
