import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions

Rectangle {
    id: root
    property string title
    property string icon: ""
    default property alias contentData: sectionContent.data

    Layout.fillWidth: true
    implicitWidth: mainColumn.implicitWidth + 28
    implicitHeight: mainColumn.implicitHeight + 28
    radius: Appearance.rounding.normal
    color: ColorUtils.applyAlpha(Appearance.m3colors.m3surfaceContainer, 0.72)
    border.width: 1
    border.color: ColorUtils.applyAlpha(Appearance.colors.colPrimary, 0.20)

    ColumnLayout {
        id: mainColumn
        anchors {
            fill: parent
            margins: 14
        }
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            spacing: 8
            MaterialSymbol {
                visible: root.icon && root.icon.length > 0
                text: root.icon
                iconSize: Appearance.font.pixelSize.hugeass
                color: Appearance.colors.colPrimary
            }
            StyledText {
                text: root.title
                font.pixelSize: Appearance.font.pixelSize.larger
                font.weight: Font.DemiBold
                color: Appearance.colors.colOnLayer0
            }
            Item { Layout.fillWidth: true }
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 1
            color: ColorUtils.applyAlpha(Appearance.colors.colPrimary, 0.14)
        }

        ColumnLayout {
            id: sectionContent
            Layout.fillWidth: true
            spacing: 6
        }
    }
}
