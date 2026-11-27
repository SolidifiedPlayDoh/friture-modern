import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import QtQuick.Layouts 1.15

RowLayout {
    id: controlBar
    objectName: "controlBar"
    spacing: 6

    required property var viewModel

    ComboBox {
        id: widgetSelector
        model: [
            "Scope",
            "FFT Spectrum",
            "2D Spectrogram",
            "Octave Spectrum",
            "Generator",
            "Delay Estimator",
            "Long-time levels",
            "Pitch Tracker"
        ]
        currentIndex: viewModel.currentIndex
        onCurrentIndexChanged: viewModel.currentIndex = currentIndex
        ToolTip.text: "Select analyzer type"

        implicitWidth: 180
        Layout.preferredWidth: implicitWidth
        Layout.minimumWidth: 160
        Layout.rightMargin: 8
        Layout.fillWidth: false
    }

    ToolButton {
        id: settingsButton
        icon.source: "qrc:/images-src/dock-settings.svg"
        ToolTip.text: "Widget settings"
        icon.color: Material.foreground
        display: AbstractButton.IconOnly
        implicitWidth: 40
        implicitHeight: 36
        onClicked: viewModel.onSettingsClicked()
    }

    ToolButton {
        id: movePreviousButton
        icon.source: "qrc:/images-src/dock-move-previous.svg"
        ToolTip.text: "Move dock left"
        icon.color: Material.foreground
        display: AbstractButton.IconOnly
        implicitWidth: 40
        implicitHeight: 36
        onClicked: viewModel.onMovePreviousClicked()
    }

    ToolButton {
        id: moveNextButton
        icon.source: "qrc:/images-src/dock-move-next.svg"
        ToolTip.text: "Move dock right"
        icon.color: Material.foreground
        display: AbstractButton.IconOnly
        implicitWidth: 40
        implicitHeight: 36
        onClicked: viewModel.onMoveNextClicked()
    }

    ToolButton {
        id: closeButton
        icon.source: "qrc:/images-src/dock-close.svg"
        ToolTip.text: "Remove dock"
        icon.color: "#ff8585"
        display: AbstractButton.IconOnly
        implicitWidth: 40
        implicitHeight: 36
        onClicked: viewModel.onCloseClicked()
    }

    Item {
        Layout.fillWidth: true
    }
}
