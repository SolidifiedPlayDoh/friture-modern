import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Material 2.12
import QtQuick.Layouts 1.2
import Friture 1.0

Rectangle {
    color: Material.background
    anchors.fill: parent

    property string fixedFont

    TileLayout {
        id: root
        objectName: "main_tile_layout"
        anchors.fill: parent
    }
}
