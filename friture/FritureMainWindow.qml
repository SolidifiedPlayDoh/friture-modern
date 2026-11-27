import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import QtQuick.Layouts 1.2
import Friture 1.0

Rectangle {
    id: mainWindow
    anchors.fill: parent

    Material.theme: Material.Dark
    Material.accent: "#5eb3ff"
    Material.foreground: "#e8eaf0"
    Material.background: "#151821"

    required property MainWindowViewModel main_window_view_model
    required property string fixedFont

    color: Material.background

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        ToolBar {
            id: toolBar
            Layout.fillWidth: true
            padding: 6
            topPadding: 8
            bottomPadding: 8
            spacing: 4

            background: Rectangle {
                implicitHeight: 48
                color: Material.background

                Rectangle {
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 1
                    color: Qt.rgba(Material.foreground.r, Material.foreground.g, Material.foreground.b, 0.09)
                }
            }

            RowLayout {
                spacing: 10
                anchors.fill: parent

                Rectangle {
                    width: 4
                    radius: 2
                    Layout.fillHeight: true
                    Layout.maximumHeight: 28
                    color: Material.accent
                    visible: mainWindow.main_window_view_model.toolbar_view_model.recording
                }

                ToolButton {
                    id: startButton
                    checkable: true
                    flat: false
                    display: AbstractButton.TextBesideIcon
                    checked: mainWindow.main_window_view_model.toolbar_view_model.recording
                    icon.source: startButton.checked ? "qrc:/images-src/stop.svg" : "qrc:/images-src/start.svg"
                    text: startButton.checked ? qsTr("Stop") : qsTr("Start")
                    ToolTip.text: qsTr("Start / stop analyzing live audio")

                    icon.height: 26
                    icon.width: 26
                    onClicked: mainWindow.main_window_view_model.toolbar_view_model.recording_toggle()
                }

                ToolButton {
                    id: newDockButton
                    display: AbstractButton.IconOnly
                    icon.source: "qrc:/images-src/new-dock.svg"
                    ToolTip.text: qsTr("Add a new analyzer dock")

                    icon.height: 26
                    icon.width: 26
                    onClicked: mainWindow.main_window_view_model.toolbar_view_model.new_dock()
                }

                Item { Layout.fillWidth: true }

                ToolButton {
                    id: settingsButton
                    display: AbstractButton.IconOnly
                    icon.source: "qrc:/images-src/tools.svg"
                    ToolTip.text: qsTr("Audio device and application settings")

                    icon.height: 26
                    icon.width: 26
                    onClicked: mainWindow.main_window_view_model.toolbar_view_model.settings()
                }

                ToolButton {
                    id: aboutButton
                    display: AbstractButton.IconOnly
                    icon.source: "qrc:/images-src/window-icon.svg"
                    ToolTip.text: qsTr("About Friture")

                    icon.height: 26
                    icon.width: 26
                    onClicked: mainWindow.main_window_view_model.toolbar_view_model.about()
                }
            }
        }

        MainWindow {
            id: centralWidget
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 12
            fixedFont: mainWindow.fixedFont
            main_window_view_model: mainWindow.main_window_view_model
        }
    }
}
