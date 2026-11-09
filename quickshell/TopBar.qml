pragma ComponentBehavior: Bound

import Quickshell.Wayland
import Quickshell.Services.UPower
import Quickshell.Io // for Process
import Quickshell.Hyprland
import Quickshell // for PanelWindow
import QtQuick.Layouts
import QtQuick // for Text

Scope {
    id: root
    property string time

    Variants {
        model: Quickshell.screens

        PanelWindow {
            color: "transparent"
            required property var modelData
            screen: modelData

            anchors {
                top: true
                left: true
                right: true
            }

            implicitHeight: 20

            Item {
                anchors.fill: parent

                // Left: Workspaces & Active Window Name
                RowLayout {
                    id: leftBar
                    spacing: 15
                    anchors {
                        left: parent.left
                        verticalCenter: parent.verticalCenter
                        right: parent.horizontalCenter
                        rightMargin: 80 // Prevents overlap with center time
                    }

                    RowLayout {
                        spacing: 8
                        Repeater {
                            model: Math.max(Hyprland.workspaces.values.length, Hyprland.focusedWorkspace?.id || 0)
                            Text {
                                required property int index
                                property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
                                property bool isActive: Hyprland.focusedWorkspace?.id == (index + 1)
                                text: index + 1
                                color: isActive ? '#ef6565' : (ws ? "#FFFFFF" : "#aaaaaa")
                                font {
                                    pixelSize: 14
                                    bold: true
                                }
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: Hyprland.dispatch("hl.dsp.focus({workspace = " + (parent.index + 1) + "})")
                                }
                            }
                        }
                    }

                    // Active Window Title aligned to the right of the workspaces section
                    Text {
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignLeft
                        text: Hyprland.activeToplevel?.wayland?.activated ? Hyprland.activeToplevel?.wayland.appId : "Desktop"
                        color: "white"
                        elide: Text.ElideRight // Clips text gracefully if it gets too long
                    }
                }

                // Center: Time
                Text {
                    anchors.centerIn: parent
                    text: root.time
                    color: "white"
                }

                // Right: Battery
                Text {
                    id: battery
                    anchors {
                        right: parent.right
                        verticalCenter: parent.verticalCenter
                    }

                    color: "white"
                    property int soc: UPower.displayDevice.percentage * 100
                    property bool isCharging: UPower.displayDevice.state === UPowerDeviceState.Charging
                    property var chargeRate: Math.round(UPower.displayDevice.changeRate)
                    property string mode: ["󰌪", "", ""][PowerProfiles.profile]

                    text: `${mode} ${soc}% (${isCharging ? "+" : "-"}${chargeRate}W)`
                }
            }
        }
    }

    Process {
        id: dateProc
        command: ["date", "+%d-%m-%y %R %A"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: root.time = this.text
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: dateProc.running = true
    }
}
