import QtQuick
import waku

PanelWindow {
    id: root

    name: "keybinds"
    visible: false
    implicitWidth: 740
    implicitHeight: contentCol.implicitHeight + 64
    layer: WlrLayer.Overlay
    keyboardFocus: WlrKeyboardFocus.OnDemand
    dismissOnEscape: true
    dismissOnBlur: true
    hideDelay: 160
    color: "transparent"

    component KeyRow: Row {
        property string keys: ""
        property string desc: ""
        spacing: 10
        width: parent ? parent.width : 320

        Rectangle {
            width: Math.max(138, keyLabel.implicitWidth + 14)
            height: 22
            radius: 6
            color: Theme.fill
            anchors.verticalCenter: parent.verticalCenter

            Text {
                id: keyLabel
                anchors.centerIn: parent
                text: keys
                color: Theme.accent
                font.family: Theme.fontFamily
                font.pixelSize: Theme.smallFontSize
                font.bold: true
            }
        }

        Text {
            text: desc
            color: Theme.text
            font.family: Theme.fontFamily
            font.pixelSize: Theme.smallFontSize
            anchors.verticalCenter: parent.verticalCenter
            elide: Text.ElideRight
        }
    }

    component SectionHeader: Text {
        color: Theme.caution
        font.family: Theme.fontFamily
        font.pixelSize: Theme.smallFontSize
        font.bold: true
        topPadding: 6
        bottomPadding: 2
    }

    Rectangle {
        id: card

        anchors.fill: parent
        anchors.margins: 12
        radius: 14
        color: Theme.popupSurface
        border.color: Theme.popupBorder
        border.width: 1
        opacity: root.visible ? 1 : 0

        Behavior on opacity {
            NumberAnimation { duration: 120 }
        }

        Column {
            id: contentCol

            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            spacing: 12

            Row {
                width: parent.width

                Text {
                    text: "Keybindings"
                    color: Theme.accent
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSize + 4
                    font.bold: true
                }

                Item { width: parent.width - 270; height: 1 }

                Text {
                    text: "Alt + /  or  Esc to close"
                    color: Theme.text
                    opacity: 0.6
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.smallFontSize
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Rectangle {
                width: parent.width
                height: 1
                color: Theme.popupBorder
            }

            Row {
                width: parent.width
                spacing: 24

                Column {
                    width: (parent.width - 24) / 2
                    spacing: 5

                    SectionHeader { text: "APPS & SYSTEM" }
                    KeyRow { keys: "Alt + T"; desc: "New Windows Terminal" }
                    KeyRow { keys: "Alt + Q"; desc: "Close focused window" }
                    KeyRow { keys: "Alt + M"; desc: "Minimize focused window" }
                    KeyRow { keys: "Alt + Shift + O"; desc: "Reload waku" }
                    KeyRow { keys: "Alt + /"; desc: "Toggle this cheatsheet" }
                    KeyRow { keys: "Alt + W"; desc: "Wallpaper picker" }

                    SectionHeader { text: "FOCUS & MOVE" }
                    KeyRow { keys: "Alt + Arrows"; desc: "Focus window" }
                    KeyRow { keys: "Alt + Shift + Arrows"; desc: "Move / swap window" }
                    KeyRow { keys: "Alt + Enter"; desc: "Promote to main slot" }
                    KeyRow { keys: "Alt + Shift + [ / ]"; desc: "Focus prev / next" }
                }

                Column {
                    width: (parent.width - 24) / 2
                    spacing: 5

                    SectionHeader { text: "LAYOUT & RESIZE" }
                    KeyRow { keys: "Alt + F"; desc: "Toggle float / tile" }
                    KeyRow { keys: "Alt + Shift + M"; desc: "Toggle monocle" }
                    KeyRow { keys: "Alt + Shift + L"; desc: "Cycle layout" }
                    KeyRow { keys: "Alt + = / -"; desc: "Resize horizontal" }
                    KeyRow { keys: "Ctrl + Alt + = / -"; desc: "Resize vertical" }
                    KeyRow { keys: "Alt + X / Y"; desc: "Flip horizontal / vertical" }
                    KeyRow { keys: "Alt + Shift + R"; desc: "Retile all windows" }
                    KeyRow { keys: "Alt + P"; desc: "Pause tiler" }

                    SectionHeader { text: "STACKS & DESKTOPS" }
                    KeyRow { keys: "Ctrl+Alt+Shift+Arrows"; desc: "Stack window" }
                    KeyRow { keys: "Alt + ;"; desc: "Unstack window" }
                    KeyRow { keys: "Alt + [ / ]"; desc: "Cycle stack" }
                    KeyRow { keys: "Alt + 1..9"; desc: "Switch to desktop" }
                    KeyRow { keys: "Alt + Shift + 1..9"; desc: "Move window to desktop" }
                    KeyRow { keys: "Alt + , / ."; desc: "Prev / next desktop" }
                }
            }
        }
    }
}
