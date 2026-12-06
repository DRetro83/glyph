// Glyph sign-in screen: the on-screen keyboard, only when you press KEYBOARD.
// Kept apart from Main.qml: when Qt's virtual keyboard is not installed this file
// does not load, KEYBOARD stays away and signing in works as always.
// Because the theme has its own keyboard panel, SDDM no longer pops one up by itself
// at every click in the password box.
import QtQuick 2.0
import QtQuick.VirtualKeyboard 2.1

InputPanel {
    property bool shown: false
    active: shown
    visible: shown
    // the keyboard's own hide key (bottom right) hides it too
    Connections { target: Qt.inputMethod
        function onVisibleChanged() { if (!Qt.inputMethod.visible) shown = false } }
}
