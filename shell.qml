import Quickshell
import Quickshell.Wayland
import QtQuick

ShellRoot {
    id: root

    // Reserved space
    PanelWindow {
        id: reserve
        color: 'transparent'

        implicitHeight: 32

        anchors {
            top: true
            left: true
            right: true
        }
    }

    // Actual pill
    PanelWindow {
        id: overlay
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        color: "transparent"

        anchors {
            top: true
            left: true
            right: true
            bottom: true
        }

        mask: pillRegion
        Region {
            id: pillRegion
            item: pill
        }

        Pill {
            id: pill

            HoverHandler {
                onHoveredChanged: {
                    console.log(pill.variant);
                    if (pill.variant == "default")
                        pill.loadVariant("seconds");
                    else
                        pill.loadVariant("default");
                }
            }
        }
    }
}

// import Quickshell
// import Quickshell.Wayland
// import QtQuick
// import QtQuick.Layouts
// import "Singletons"

// ShellRoot {
//     id: root

//     property int reserveM: 8

//     /**
//      * Reserve space for the bar
//      */
//     PanelWindow {
//         id: reserve
//         color: "green"
//         exclusionMode: ExclusionMode.Normal
//         aboveWindows: true

//         anchors {
//             top: true
//             left: true
//             right: true
//         }

//         // ??? Why must these be different
//         implicitHeight: 32 + root.reserveM * 2
//         exclusiveZone: 24 + root.reserveM * 2

//         mask: emptyReserve
//         Region {
//             id: emptyReserve
//         }
//     }

//     /**
//      * Holds every state
//      */
//     PanelWindow {
//         id: overlay
//         exclusionMode: ExclusionMode.Ignore
//         WlrLayershell.layer: WlrLayer.Overlay
//         color: "transparent"

//         anchors {
//             top: true
//             left: true
//             right: true
//             bottom: true
//         }

//         mask: pillRegion
//         Region {
//             id: pillRegion
//             item: pill
//         }

//         Item {
//             id: state

//             anchors.topMargin: 8
//             anchors.bottomMargin: 8
//             height: pill.hovered ? 32 * 2 : 32

//             anchors {
//                 top: parent.top
//                 left: parent.left
//                 right: parent.right
//             }

//             Rectangle {
//                 id: pill
//                 color: Theme.background
//                 anchors.horizontalCenter: parent.horizontalCenter
//                 anchors.verticalCenter: parent.top

//                 height: parent.height
//                 width: 64
//                 radius: 16

//                 anchors.topMargin: 8

//                 property bool hovered: false

//                 HoverHandler {
//                     onHoveredChanged: pill.hovered = hovered
//                 }

//                 Text {
//                     id: label
//                     anchors.centerIn: parent
//                     text: pill.hovered ? Time.fmt("HH:mm:ss") : Time.fmt("HH:mm")
//                     color: Theme.primary
//                     font.pixelSize: 14
//                 }

//                 Behavior on width {
//                     NumberAnimation {
//                         duration: 500
//                         easing.type: Easing.OutExpo
//                     }
//                 }

//                 Behavior on height {
//                     NumberAnimation {
//                         duration: 500
//                         easing.type: Easing.OutExpo
//                     }
//                 }
//             }
//         }

//         // Item {
//         //     id: bar
//         //     anchors {
//         //         top: parent.top
//         //         left: parent.left
//         //         right: parent.right
//         //     }
//         //     anchors.topMargin: 8       // the top gap; Niri handles the rest
//         //     height: 32

//         //     Rectangle {
//         //         id: pill
//         //         anchors.horizontalCenter: parent.horizontalCenter
//         //         anchors.verticalCenter: parent.verticalCenter
//         //         height: parent.height
//         //         width: hovered ? 80 : 70
//         //         radius: 9999
//         //         color: Theme.background

//         //         property bool hovered: false

//         //         Behavior on width {
//         //             NumberAnimation {
//         //                 duration: 500
//         //                 easing.type: Easing.OutExpo
//         //             }
//         //         }

//         //         Text {
//         //             id: label
//         //             anchors.centerIn: parent
//         //             text: pill.hovered ? Time.fmt("HH:mm:ss") : Time.fmt("HH:mm")
//         //             color: Theme.primary
//         //             font.pixelSize: 14
//         //         }

//         //         HoverHandler {
//         //             onHoveredChanged: pill.hovered = hovered
//         //         }
//         //     }
//         // }
//     }
// }
