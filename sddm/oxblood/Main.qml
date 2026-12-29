import QtQuick
import QtQuick.Controls.Basic

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#151515"

    property color silver: "#A1A1A1"
    property color foreground: "#D2D2D2"
    property color accent: "#803B46"
    property color surface: "#242424"
    property string mono: "JetBrains Mono"
    property date now: new Date()

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.now = new Date()
    }

    function authenticate() {
        if (username.text.length > 0 && session.currentIndex >= 0) {
            message.text = ""
            sddm.login(username.text, password.text,
                       session.currentIndex)
        }
    }

    Connections {
        target: sddm

        function onLoginFailed() {
            message.text = "Authentication failed"
            password.clear()
            password.forceActiveFocus()
        }

        function onLoginSucceeded() {
            password.clear()
        }
    }

    component OxbloodField: TextField {
        color: root.foreground
        placeholderTextColor: "#858585"
        font.family: root.mono
        font.pixelSize: 14
        padding: 12
        selectByMouse: true

        background: Rectangle {
            color: root.surface
            radius: 3
            border.width: 1
            border.color: parent.activeFocus
                          ? root.accent : "#363336"
        }
    }

    component OxbloodButton: Button {
        font.family: root.mono
        font.pixelSize: 12
        palette.buttonText: root.foreground

        background: Rectangle {
            color: parent.down ? "#803B46"
                 : parent.hovered ? "#363336"
                 : root.surface
            radius: 3
            border.color: parent.activeFocus
                          ? root.accent : "#363336"
        }
    }

    // Clock
    Text {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.margins: 32
        text: Qt.formatTime(root.now, "HH:mm")
        color: root.silver
        font.family: root.mono
        font.pixelSize: 22
    }

    Text {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 32
        text: Qt.formatDate(root.now, "yyyy.MM.dd")
        color: root.silver
        font.family: root.mono
        font.pixelSize: 14
    }

    // Login
    Column {
        anchors.centerIn: parent
        width: 320
        spacing: 14

        // Eclipse
        Item {
            width: 80
            height: 80
            anchors.horizontalCenter: parent.horizontalCenter

            Rectangle {
                x: 6
                y: 6
                width: 72
                height: 72
                radius: 36
                color: root.accent
            }

            Rectangle {
                width: 72
                height: 72
                radius: 36
                color: root.color
                border.color: root.silver
                border.width: 1
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "OXBLOOD"
            color: root.foreground
            font.family: root.mono
            font.pixelSize: 26
            font.letterSpacing: 6
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: sddm.hostname
            color: "#858585"
            font.family: root.mono
            font.pixelSize: 13
        }

        Item {
            width: 1
            height: 12
        }

        OxbloodField {
            id: username
            width: parent.width
            height: 44
            text: userModel.lastUser
            placeholderText: "Username"
            onAccepted: password.forceActiveFocus()
        }

        OxbloodField {
            id: password
            width: parent.width
            height: 44
            placeholderText: "Password"
            echoMode: TextInput.Password
            focus: true
            onAccepted: root.authenticate()
        }

        OxbloodButton {
            width: parent.width
            height: 40
            text: "Sign in"
            onClicked: root.authenticate()
        }

        Text {
            id: message
            width: parent.width
            height: 20
            horizontalAlignment: Text.AlignHCenter
            color: "#C77B87"
            font.family: root.mono
            font.pixelSize: 12
        }
    }

    // Desktop session
    ComboBox {
        id: session
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 32

        width: 240
        model: sessionModel
        textRole: "name"
        currentIndex: Math.max(0, sessionModel.lastIndex)

        font.family: root.mono
        palette.button: root.surface
        palette.buttonText: root.foreground
        palette.base: root.surface
        palette.text: root.foreground
        palette.highlight: root.accent
        palette.highlightedText: root.foreground
        palette.window: root.surface
    }

    // Power controls
    Row {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 32
        spacing: 12

        OxbloodButton {
            text: "Restart"
            enabled: sddm.canReboot
            onClicked: sddm.reboot()
        }

        OxbloodButton {
            text: "Shutdown"
            enabled: sddm.canPowerOff
            onClicked: sddm.powerOff()
        }
    }

    Component.onCompleted: {
        if (username.text.length > 0)
            password.forceActiveFocus()
        else
            username.forceActiveFocus()
    }
}
