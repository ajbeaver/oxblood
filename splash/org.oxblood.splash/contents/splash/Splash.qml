import QtQuick

Rectangle {
    id: root
    color: "#151515"

    property int stage: 0

    Column {
        anchors.centerIn: parent
        spacing: 24

        // Eclipse
        Item {
            width: 96
            height: 96
            anchors.horizontalCenter: parent.horizontalCenter

            Rectangle {
                x: 6
                y: 6
                width: 86
                height: 86
                radius: 43
                color: "#803B46"
            }

            Rectangle {
                width: 86
                height: 86
                radius: 43
                color: "#151515"
                border.color: "#A1A1A1"
                border.width: 1
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "OXBLOOD"
            color: "#D2D2D2"
            font.family: "JetBrains Mono"
            font.pixelSize: 28
            font.letterSpacing: 7
        }

        // Startup progress
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 220
            height: 2
            color: "#363336"

            Rectangle {
                height: parent.height
                width: parent.width *
                       Math.min(1, Math.max(0, root.stage / 6))
                color: "#C77B87"

                Behavior on width {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutCubic
                    }
                }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Initializing workspace"
            font.family: "JetBrains Mono"
            font.pixelSize: 12
            color: "#858585"
        }
    }
}
