pragma Singleton

import QtQuick

QtObject {
    // Core surfaces
    readonly property color bg:       "#171a21"
    readonly property color surface:  "#242936"
    readonly property color elevated: "#2d3443"

    // Text
    readonly property color fg:       "#e6eaf2"
    readonly property color muted:    "#9aa5b5"

    // Accent and state colors
    readonly property color primary:  "#89b4fa"
    readonly property color active:   "#a6e3a1"
    readonly property color alert:    "#f38ba8"
    readonly property color warning:  "#f9e2af"

    // Optional convenience values
    readonly property color border:   "#3b4354"
    readonly property color disabled: "#626b7b"
}