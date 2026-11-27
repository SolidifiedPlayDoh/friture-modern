import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import QtQuick.Layouts 1.2

Rectangle {
    color: Material.background

    radius: 12
    border.width: 1
    border.color: Qt.rgba(Material.foreground.r, Material.foreground.g, Material.foreground.b, 0.09)

    property string fixedFont

    ColumnLayout {
        id: root
        anchors.fill: parent
        anchors.margins: 1
        spacing: 8

        Item {
            id: control_bar_container
            objectName: "control_bar_container"
            Layout.fillWidth: true
            Layout.preferredHeight: 44
            Layout.maximumHeight: 44
            Layout.minimumHeight: 44
            Layout.leftMargin: 10
            Layout.rightMargin: 10
            Layout.topMargin: 8
        }

        Item {
            id: audio_widget_container
            objectName: "audio_widget_container"
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 12
            Layout.topMargin: 0
        }
    }
}
