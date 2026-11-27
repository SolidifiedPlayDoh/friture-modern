import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import Friture 1.0

Row {
    id: sineSettingsRoot
    spacing: 8
    required property Sine_Generator_Settings_View_Model viewModel

    Text {
        text: "Frequency:"
        color: Material.foreground
        anchors.verticalCenter: parent.verticalCenter
    }

    DecimalSpinBox {   
        binding: sineSettingsRoot.viewModel.frequency
        onDecimalValueModified: sineSettingsRoot.viewModel.frequency = decimalValue
    }
}