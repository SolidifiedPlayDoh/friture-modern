import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12

Rectangle {
    id: root
    required property var viewModel
    required property string fixedFont


    color: Material.background
    anchors.fill: parent

    Column {
        spacing: 8
        anchors.fill: parent
        anchors.margins: 12

        Row {
            spacing: 8
            Label {
                text: qsTr("Delay:")
                font.pointSize: 14
                color: Material.foreground
            }
            Label {
                text: viewModel.delay
                font.pointSize: 14
                font.bold: true
                color: Material.foreground
            }
        }
        Row {
            spacing: 8
            Label {
                text: qsTr("Confidence:")
                color: Material.foreground
            }
            Label {
                id: correlationLabel
                text: viewModel.correlation
                color: Material.foreground
            }
        }
        Row {
            spacing: 8
            Label {
                text: qsTr("Polarity:")
                color: Material.foreground
            }
            Label {
                text: viewModel.polarity
                font.pointSize: 14
                font.bold: true
                color: Material.foreground
            }
        }
        Label {
            text: viewModel.channel_info
            wrapMode: Text.WordWrap
            color: Material.foreground
        }
    }
}
