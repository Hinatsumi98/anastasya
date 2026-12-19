import qs.modules.common
import qs.modules.common.functions
import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls

/**
 * Material 3 styled TextArea (Anastasya Cryo glass style)
 */
TextArea {
    id: root
    Material.theme: Material.System
    Material.accent: Appearance.m3colors.m3primary
    Material.primary: Appearance.m3colors.m3primary
    Material.background: Appearance.m3colors.m3surface
    Material.foreground: Appearance.m3colors.m3onSurface
    Material.containerStyle: Material.Filled
    renderType: Text.QtRendering

    selectedTextColor: Appearance.m3colors.m3onSecondaryContainer
    selectionColor: Appearance.colors.colSecondaryContainer
    placeholderTextColor: Appearance.m3colors.m3outline

    background: Rectangle {
        implicitHeight: 52
        radius: Appearance.rounding.small
        color: ColorUtils.applyAlpha(Appearance.m3colors.m3surfaceContainerLowest, 0.78)
        border.width: root.focus ? 1.5 : 1
        border.color: root.focus
            ? Appearance.colors.colPrimary
            : root.hovered
                ? ColorUtils.applyAlpha(Appearance.colors.colPrimary, 0.45)
                : ColorUtils.applyAlpha(Appearance.colors.colOutlineVariant, 0.8)

        Behavior on border.color {
            animation: Appearance.animation.elementMoveFast.colorAnimation.createObject(this)
        }
    }

    font {
        family: Appearance.font.family.main
        pixelSize: Appearance?.font.pixelSize.small ?? 15
        hintingPreference: Font.PreferFullHinting
        variableAxes: Appearance.font.variableAxes.main
    }
    wrapMode: TextEdit.Wrap
}
