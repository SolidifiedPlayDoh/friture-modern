import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import Friture 1.0

Column {
    id: root
    required property Sweep_Generator_Settings_View_Model viewModel

    spacing: 8

    Row {
        spacing: 8

        Text {
            text: "Start frequency:"
            color: Material.foreground
            anchors.verticalCenter: parent.verticalCenter
        }

        DecimalSpinBox {   
            binding: root.viewModel.start_frequency
            onDecimalValueModified: root.viewModel.start_frequency = decimalValue
        }
    }

    Row {
        spacing: 8

        Text {
            text: "Stop frequency:"
            color: Material.foreground
            anchors.verticalCenter: parent.verticalCenter
        }

        DecimalSpinBox {   
            binding: root.viewModel.stop_frequency
            onDecimalValueModified: root.viewModel.stop_frequency = decimalValue
        }
    }

    Row {
        spacing: 8

        Text {
            text: "Period:"
            color: Material.foreground
            anchors.verticalCenter: parent.verticalCenter
        }
        DecimalSpinBox {   
            binding: root.viewModel.period
            onDecimalValueModified: root.viewModel.period = decimalValue
            suffix: " s"
            decimalFrom: 0.01
            decimalTo: 60
        }
    }
}
