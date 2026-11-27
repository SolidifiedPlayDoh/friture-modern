import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Shapes 1.15
import QtQuick.Controls.Material 2.12

Rectangle {
    id: background

    gradient: Gradient {
        GradientStop { position: -0.5; color: Material.background }
        GradientStop { position: 0.5; color: Qt.darker(Material.background, 1.12) }
    }
}
