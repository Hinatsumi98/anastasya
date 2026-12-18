import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import Quickshell.Io

ShellRoot {
    id: root

    // Global UI state
    property bool musicOpen: false
    property bool powerOpen: false

    // Spotify state
    property string trackStatus: "Stopped"
    property string trackTitle: "Nothing playing"
    property string trackArtist: "Spotify"
    property string trackLyric: "❄"

    // Poll lyrics.py every 2 seconds
    Process {
        id: spotifyPoll
        command: ["python3", Quickshell.env("HOME") + "/.config/quickshell/anastasya/lyrics.py"]
        stdout: SplitParser {
            onRead: data => {
                try {
                    const obj = JSON.parse(data);
                    root.trackStatus = obj.status || "Stopped";
                    root.trackTitle = obj.title || "Nothing playing";
                    root.trackArtist = obj.artist || "Spotify";
                    root.trackLyric = obj.lyric || "❄";
                } catch (e) {}
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!spotifyPoll.running) {
                spotifyPoll.running = true;
            }
        }
    }

    // Main Left Sidebar
    PanelWindow {
        id: sidebar
        anchors {
            top: true
            bottom: true
            left: true
        }
        margins {
            top: 12
            bottom: 12
            left: 12
        }
        implicitWidth: 52
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 14
            color: "#CC0b101b"
            border.color: "#807dd3fc"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 8
                spacing: 12

                // Cryo Emblem Header
                Text {
                    Layout.alignment: Qt.AlignHCenter
                    text: "❄"
                    color: "#7dd3fc"
                    font.pixelSize: 20
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#24344d"
                }

                // Workspaces 1–5
                ColumnLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 8

                    Repeater {
                        model: 5
                        Rectangle {
                            property int wsId: index + 1
                            property bool isActive: Hyprland.focusedWorkspace?.id === wsId

                            width: 30
                            height: isActive ? 34 : 26
                            radius: 8
                            color: isActive ? "#7dd3fc" : "#121a2b"
                            border.color: isActive ? "#7dd3fc" : "#24344d"
                            border.width: 1

                            Behavior on height { NumberAnimation { duration: 150 } }
                            Behavior on color { ColorAnimation { duration: 150 } }

                            Text {
                                anchors.centerIn: parent
                                text: wsId
                                color: isActive ? "#0b101b" : "#94a3b8"
                                font.family: "JetBrainsMono Nerd Font"
                                font.bold: isActive
                                font.pixelSize: 12
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    Hyprland.dispatch("hl.dsp.focus({ workspace = " + wsId + " })")
                                }
                            }
                        }
                    }
                }

                Item { Layout.fillHeight: true }

                // Spotify / Lyrics Toggle Button
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    width: 32
                    height: 32
                    radius: 8
                    color: root.musicOpen ? "#1e3a5f" : "transparent"
                    border.color: root.musicOpen ? "#7dd3fc" : "transparent"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: "󰝚"
                        color: root.trackStatus === "Playing" ? "#38bdf8" : "#94a3b8"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 18
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            root.musicOpen = !root.musicOpen;
                            if (root.musicOpen) root.powerOpen = false;
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#24344d"
                }

                // Vertical Clock
                ColumnLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 2

                    Text {
                        id: hourText
                        Layout.alignment: Qt.AlignHCenter
                        color: "#e2e8f0"
                        font.family: "JetBrainsMono Nerd Font"
                        font.bold: true
                        font.pixelSize: 14
                    }
                    Text {
                        id: minText
                        Layout.alignment: Qt.AlignHCenter
                        color: "#38bdf8"
                        font.family: "JetBrainsMono Nerd Font"
                        font.bold: true
                        font.pixelSize: 14
                    }

                    Timer {
                        interval: 1000
                        running: true
                        repeat: true
                        triggeredOnStart: true
                        onTriggered: {
                            const d = new Date();
                            hourText.text = String(d.getHours()).padStart(2, '0');
                            minText.text = String(d.getMinutes()).padStart(2, '0');
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#24344d"
                }

                // Power / Session Menu Toggle Button
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    width: 32
                    height: 32
                    radius: 8
                    color: root.powerOpen ? "#1e3a5f" : "transparent"
                    border.color: root.powerOpen ? "#7dd3fc" : "transparent"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: "⏻"
                        color: root.powerOpen ? "#7dd3fc" : "#94a3b8"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 18
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            root.powerOpen = !root.powerOpen;
                            if (root.powerOpen) root.musicOpen = false;
                        }
                    }
                }
            }
        }
    }

    // Spotify Now-Playing & Lyrics Popup
    PanelWindow {
        visible: root.musicOpen
        anchors {
            bottom: true
            left: true
        }
        margins {
            bottom: 135
            left: 72
        }
        implicitWidth: 280
        implicitHeight: 150
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 14
            color: "#E00b101b"
            border.color: "#807dd3fc"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 8

                Text {
                    Layout.fillWidth: true
                    text: root.trackTitle
                    color: "#e2e8f0"
                    font.family: "JetBrainsMono Nerd Font"
                    font.bold: true
                    font.pixelSize: 13
                    elide: Text.ElideRight
                }

                Text {
                    Layout.fillWidth: true
                    text: root.trackArtist
                    color: "#94a3b8"
                    font.family: "JetBrainsMono Nerd Font"
                    font.pixelSize: 11
                    elide: Text.ElideRight
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#24344d"
                }

                Text {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    text: root.trackLyric
                    color: "#7dd3fc"
                    font.family: "JetBrainsMono Nerd Font"
                    font.italic: true
                    font.pixelSize: 11
                    wrapMode: Text.WordWrap
                    verticalAlignment: Text.AlignVCenter
                }

                // Controls
                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 22

                    Text {
                        text: "󰒮"
                        color: "#e2e8f0"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 18
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Hyprland.dispatch('hl.dsp.exec_cmd("playerctl -p spotify previous")')
                        }
                    }

                    Text {
                        text: root.trackStatus === "Playing" ? "󰏤" : "󰐊"
                        color: "#38bdf8"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 22
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Hyprland.dispatch('hl.dsp.exec_cmd("playerctl -p spotify play-pause")')
                        }
                    }

                    Text {
                        text: "󰒭"
                        color: "#e2e8f0"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 18
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Hyprland.dispatch('hl.dsp.exec_cmd("playerctl -p spotify next")')
                        }
                    }
                }
            }
        }
    }

    // Power / Session Menu Popup
    PanelWindow {
        visible: root.powerOpen
        anchors {
            bottom: true
            left: true
        }
        margins {
            bottom: 12
            left: 72
        }
        implicitWidth: 200
        implicitHeight: 220
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 14
            color: "#E00b101b"
            border.color: "#807dd3fc"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 6

                Repeater {
                    model: [
                        { icon: "󰌾", label: "Lock",            cmd: 'hl.dsp.exec_cmd("hyprlock")' },
                        { icon: "󰑓", label: "Reload Hyprland", cmd: 'hl.dsp.exec_cmd("hyprctl reload")' },
                        { icon: "󰍃", label: "Logout",          cmd: 'hl.dsp.exit()' },
                        { icon: "󰜉", label: "Reboot",          cmd: 'hl.dsp.exec_cmd("systemctl reboot")' },
                        { icon: "⏻", label: "Shutdown",        cmd: 'hl.dsp.exec_cmd("systemctl poweroff")' }
                    ]

                    Rectangle {
                        Layout.fillWidth: true
                        height: 34
                        radius: 8
                        color: btnArea.containsMouse ? "#121a2b" : "transparent"
                        border.color: btnArea.containsMouse ? "#24344d" : "transparent"
                        border.width: 1

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 10

                            Text {
                                text: modelData.icon
                                color: modelData.label === "Shutdown" ? "#f87171" : "#7dd3fc"
                                font.family: "JetBrainsMono Nerd Font"
                                font.pixelSize: 15
                            }

                            Text {
                                text: modelData.label
                                color: "#e2e8f0"
                                font.family: "JetBrainsMono Nerd Font"
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            id: btnArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.powerOpen = false;
                                Hyprland.dispatch(modelData.cmd);
                            }
                        }
                    }
                }
            }
        }
    }
}
