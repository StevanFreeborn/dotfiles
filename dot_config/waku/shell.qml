import QtQuick
import waku
import waku.services as S
import waku.widgets
import "widgets"

ShellRoot {
    Component.onCompleted: S.Tiling.enabled = true

    Panel {
        screens: ["all"]
        edge: Panel.Top
        thickness: 38
        exclusive: true
        backdrop: Backdrop.Blur

        content: PanelLayout {
            start: [
                Workspaces {}
            ]
            center: [
                Clock { format: "ddd, MMM d  HH:mm" }
            ]
            end: [
                Media {},
                Wallpapers {
                    imagePath: S.Shell.env("USERPROFILE") + "/.config/waku/wallpapers"
                    icon: "\ue91b"
                    visible: S.Wallpapers.available
                    hotkey: ""
                    orientation: "landscape"
                    imageWidth: 320
                    cornerRadius: 12
                    accentColor: Theme.accent
                },
                Volume {},
                Wifi {},
                Bluetooth {},
                Battery {},
                Cpu {},
                Memory {}
            ]
        }
    }

    KeybindsOverlay {}
}
