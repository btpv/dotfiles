import QtQuick
import Quickshell
import Quickshell.Hyprland

// Apple / KDE style application menu bar
// Structure: Apple menu, active app menu, then File, Edit, View, Go, Run.

Row {
    id: root
    spacing: 2
    implicitHeight: 24

    property color textColor: "#f5f5f7"
    property color hoverColor: "#4a90e633"
    property string appName: Hyprland.activeToplevel?.wayland?.appId || "Desktop"

    // ============================ APPLE MENU ============================

    Item {
        id: appleItem
        implicitWidth: 22
        implicitHeight: 24
        property bool open: false

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: appleMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: appleMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: appleItem.open = !appleItem.open
        }

        Text {
            anchors.centerIn: parent
            text: "\uF8FF"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: appleMenu
            visible: appleItem.open
            x: 0
            y: appleItem.height
            width: 250
            height: 180

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: appleCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: appleRowAbout
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowAboutMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowAboutMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appleItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "About " + root.appName
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appleRowSep1
                    height: 6
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        color: "#3b4354"
                    }
                }

                Item {
                    id: appleRowSettings
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowSettingsMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowSettingsMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appleItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Settings"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appleRowSep2
                    height: 6
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        color: "#3b4354"
                    }
                }

                Item {
                    id: appleRowSleep
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowSleepMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowSleepMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            appleItem.open = false
                            Quickshell.execDetached(["systemctl", "suspend"]);
                        }
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Sleep"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appleRowRestart
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowRestartMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowRestartMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            appleItem.open = false
                            Quickshell.execDetached(["systemctl", "restart", "quickshell"]);
                        }
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Restart"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appleRowShutDown
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowShutDownMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowShutDownMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            appleItem.open = false
                            Quickshell.execDetached(["systemctl", "poweroff"]);
                        }
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Shut Down"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appleRowSep3
                    height: 6
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        color: "#3b4354"
                    }
                }

                Item {
                    id: appleRowLogOut
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appleRowLogOutMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appleRowLogOutMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appleItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Log Out"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ ACTIVE APP MENU ============================

    Item {
        id: appItem
        implicitWidth: 110
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: appMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: appMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                fileItem.open = false
                editItem.open = false
                viewItem.open = false
                goItem.open = false
                runItem.open = false
                appItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: root.appName
            font.pixelSize: 13
            font.bold: true
            color: root.textColor
        }

        Item {
            id: appMenu
            visible: appItem.open
            x: 0
            y: appItem.height
            width: 200
            height: 100

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: appCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: appRowNew
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appRowNewMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appRowNewMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "New Window"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appRowOpen
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appRowOpenMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appRowOpenMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Open"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: appRowSep
                    height: 6
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        color: "#3b4354"
                    }
                }

                Item {
                    id: appRowQuit
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: appRowQuitMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: appRowQuitMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: appItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Quit"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ FILE MENU ============================

    Item {
        id: fileItem
        implicitWidth: 120
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: fileMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: fileMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                appItem.open = false
                editItem.open = false
                viewItem.open = false
                goItem.open = false
                runItem.open = false
                fileItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "File"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: fileMenu
            visible: fileItem.open
            x: 0
            y: fileItem.height
            width: 180
            height: 96

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: fileCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: fileRowNew
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: fileRowNewMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: fileRowNewMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: fileItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "New"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: fileRowOpen
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: fileRowOpenMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: fileRowOpenMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: fileItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Open"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: fileRowClose
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: fileRowCloseMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: fileRowCloseMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: fileItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Close Window"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ EDIT MENU ============================

    Item {
        id: editItem
        implicitWidth: 130
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: editMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: editMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                appItem.open = false
                fileItem.open = false
                viewItem.open = false
                goItem.open = false
                runItem.open = false
                editItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "Edit"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: editMenu
            visible: editItem.open
            x: 0
            y: editItem.height
            width: 240
            height: 192

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: editCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: editRowUndo
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowUndoMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowUndoMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Undo"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowRedo
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowRedoMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowRedoMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Redo"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowSep
                    height: 6
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        color: "#3b4354"
                    }
                }

                Item {
                    id: editRowCut
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowCutMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowCutMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Cut"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowCopy
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowCopyMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowCopyMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Copy"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowPaste
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowPasteMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowPasteMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Paste"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowSelectAll
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowSelectAllMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowSelectAllMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Select All"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: editRowPasteMatchStyle
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: editRowPasteMatchStyleMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: editRowPasteMatchStyleMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: editItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Paste and Match Style"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ VIEW MENU ============================

    Item {
        id: viewItem
        implicitWidth: 120
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: viewMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: viewMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                appItem.open = false
                fileItem.open = false
                editItem.open = false
                goItem.open = false
                runItem.open = false
                viewItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "View"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: viewMenu
            visible: viewItem.open
            x: 0
            y: viewItem.height
            width: 180
            height: 48

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: viewCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: viewRowFullscreen
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: viewRowFullscreenMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: viewRowFullscreenMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: viewItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Enter Fullscreen"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ GO MENU ============================

    Item {
        id: goItem
        implicitWidth: 120
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: goMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: goMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                appItem.open = false
                fileItem.open = false
                editItem.open = false
                viewItem.open = false
                runItem.open = false
                goItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "Go"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: goMenu
            visible: goItem.open
            x: 0
            y: goItem.height
            width: 180
            height: 96

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: goCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: goRowBack
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: goRowBackMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: goRowBackMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: goItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Back"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: goRowForward
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: goRowForwardMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: goRowForwardMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: goItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Forward"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: goRowReload
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: goRowReloadMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: goRowReloadMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: goItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Reload"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }

    // ============================ RUN MENU ============================

    Item {
        id: runItem
        implicitWidth: 110
        implicitHeight: 24

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: runMouse.containsMouse ? root.hoverColor : "transparent"
        }

        MouseArea {
            id: runMouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                appleItem.open = false
                appItem.open = false
                fileItem.open = false
                editItem.open = false
                viewItem.open = false
                goItem.open = false
                runItem.open = true
            }
        }

        Text {
            x: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "Run"
            font.pixelSize: 13
            color: root.textColor
        }

        Item {
            id: runMenu
            visible: runItem.open
            x: 0
            y: runItem.height
            width: 180
            height: 72

            Rectangle {
                anchors.fill: parent
                radius: 10
                color: "#1c1f27"
                border.color: "#3b4354"
                border.width: 1
            }

            Column {
                id: runCol
                x: 8
                y: 8
                width: parent.width - 16
                spacing: 2

                Item {
                    id: runRowRun
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: runRowRunMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: runRowRunMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: runItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Run..."
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }

                Item {
                    id: runRowStop
                    height: 24
                    width: parent.width
                    Rectangle {
                        anchors.fill: parent
                        radius: 5
                        color: runRowStopMouse.containsMouse ? root.hoverColor : "transparent"
                    }
                    MouseArea {
                        id: runRowStopMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: runItem.open = false
                    }
                    Text {
                        x: 10
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Stop"
                        font.pixelSize: 13
                        color: root.textColor
                    }
                }
            }
        }
    }
}
