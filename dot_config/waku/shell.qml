import QtQuick
import waku
import waku.services as S
import waku.widgets
import "widgets"

ShellRoot {
    Component.onCompleted: {
        S.Tiling.enabled = true;
        S.Wallpapers.imagePath = S.Shell.env("USERPROFILE") + "/.config/waku/wallpapers";
    }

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
                Volume {},
                Wifi {},
                Bluetooth {},
                Tray {},
                Battery {},
                Cpu {},
                Memory {}
            ]
        }
    }

    KeybindsOverlay {}
}
