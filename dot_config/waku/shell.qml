import QtQuick
import waku
import waku.services as S
import waku.widgets

ShellRoot {
    Component.onCompleted: {
        S.Tiling.enabled = true;
        S.Wallpapers.configure(
            S.Shell.env("USERPROFILE") + "/.config/waku/wallpapers",
            "",
            "cursor",
            0
        );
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
                Battery {},
                Cpu {},
                Memory {}
            ]
        }
    }

    KeybindsOverlay {}

    WallpaperGallery {
        orientation: "landscape"
        imageWidth: 320
        cornerRadius: 12
        accentColor: Theme.accent
    }
}
