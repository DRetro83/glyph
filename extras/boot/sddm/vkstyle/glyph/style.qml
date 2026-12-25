// Glyph look for Qt's on-screen keyboard (the sign-in screen: KEYBOARD, bottom left).
// Written for Glyph, not taken from Qt's own styles. Square keys, IBM Plex Mono, the
// colours of the sign-in screen (its theme.conf, when it can be read; else Glyph's dark
// colours). install.sh puts it where Qt looks for keyboard styles:
//   <Qt qml folder>/QtQuick/VirtualKeyboard/Styles/glyph/style.qml
// and the sign-in screen asks for it (Keyboard.qml). When it is missing Qt shows its own.
import QtQuick 2.0
import QtQuick.VirtualKeyboard 2.1
import QtQuick.VirtualKeyboard.Styles 2.1

KeyboardStyle {
    id: s
    // colours: the sign-in screen's (config, from its theme.conf), or Glyph's own dark ones
    function c(k, d) { return (typeof config !== "undefined" && config && config[k]) ? config[k] : d }
    readonly property color cBack:  c("lo", "#141210")
    readonly property color cKey:   c("win", "#2b2722")
    readonly property color cFunc:  c("view", "#201d19")
    readonly property color cEdge:  c("hi", "#4a443c")
    readonly property color cText:  c("text", "#e8e0d2")
    readonly property color cDim:   c("dim", "#9a9184")
    readonly property color cAmber: c("amber", "#e8a33c")
    readonly property color cTitle: c("title", "#b8a78c")
    readonly property color cTink:  c("tink", "#1a1714")
    readonly property string fontName: "IBM Plex Mono"

    keyboardDesignWidth: 2560
    keyboardDesignHeight: 760
    keyboardRelativeLeftMargin: 16 / keyboardDesignWidth
    keyboardRelativeRightMargin: 16 / keyboardDesignWidth
    keyboardRelativeTopMargin: 14 / keyboardDesignHeight
    keyboardRelativeBottomMargin: 14 / keyboardDesignHeight
    readonly property real k: keyboardHeight / keyboardDesignHeight   // scale

    keyboardBackground: Rectangle {
        color: s.cBack
        Rectangle { width: parent.width; height: 2; color: s.cTitle }        // a line on top, like a title bar
    }

    // one key: a square box, a border, the label; amber while pressed
    component Box: Rectangle {
        property var key
        property bool func: false
        property bool lit: false
        anchors.fill: parent; anchors.margins: 6 * s.k
        color: key && key.pressed ? s.cAmber : (func ? s.cFunc : s.cKey)
        border.color: key && key.pressed ? s.cAmber : (lit ? s.cAmber : s.cEdge); border.width: Math.max(1, 2 * s.k)
        opacity: key && !key.enabled ? 0.4 : 1
    }
    component Label: Text {
        property var key
        property bool small: false
        anchors.centerIn: parent
        color: key && key.pressed ? s.cTink : s.cText
        font.family: s.fontName; font.bold: small; font.letterSpacing: small ? 1 : 0
        font.pixelSize: (small ? 30 : 52) * s.k
    }

    keyPanel: KeyPanel {
        Box { key: control
            Label { key: control; text: control.displayText }
            Text { visible: control.smallTextVisible; text: control.smallText
                anchors.right: parent.right; anchors.top: parent.top; anchors.margins: 10 * s.k
                color: s.cDim; font.family: s.fontName; font.pixelSize: 24 * s.k } }
    }
    backspaceKeyPanel: KeyPanel { Box { key: control; func: true; Label { key: control; text: "⌫"; font.pixelSize: 50 * s.k } } }
    languageKeyPanel:  KeyPanel { Box { key: control; func: true; Label { key: control; small: true; text: "LANG" } } }
    enterKeyPanel:     KeyPanel { Box { key: control; func: true; lit: true; Label { key: control; small: true; text: "ENTER ▸"; color: control.pressed ? s.cTink : s.cAmber } } }
    hideKeyPanel:      KeyPanel { Box { key: control; func: true; Label { key: control; small: true; text: "HIDE" } } }
    shiftKeyPanel: KeyPanel {
        Box { key: control; func: true; lit: InputContext.capsLockActive
            color: control.pressed || InputContext.shiftActive ? s.cTitle : s.cFunc
            Label { key: control; small: true; text: InputContext.capsLockActive ? "CAPS" : "SHIFT"
                color: control.pressed || InputContext.shiftActive ? s.cTink : s.cText } }
    }
    spaceKeyPanel:     KeyPanel { Box { key: control; Label { key: control; small: true; text: "SPACE"; color: control.pressed ? s.cTink : s.cDim } } }
    symbolKeyPanel:    KeyPanel { Box { key: control; func: true; Label { key: control; small: true; text: control.displayText } } }
    modeKeyPanel:      KeyPanel { Box { key: control; func: true; lit: control.mode; Label { key: control; small: true; text: control.displayText } } }
    handwritingKeyPanel: KeyPanel { Box { key: control; func: true; Label { key: control; small: true; text: "HW" } } }

    // the letter you press, shown big above your finger
    characterPreviewMargin: 0
    characterPreviewDelegate: Item {
        property string text
        id: prev
        Rectangle { anchors.fill: parent; color: s.cKey; border.color: s.cAmber; border.width: Math.max(1, 2 * s.k)
            Text { anchors.centerIn: parent; text: prev.text; color: s.cText; font.family: s.fontName; font.pixelSize: 70 * s.k } }
    }

    // hold a key: the other letters (é, è, ê …)
    alternateKeysListItemWidth: 120 * k
    alternateKeysListItemHeight: 150 * k
    alternateKeysListDelegate: Item {
        id: alt
        width: s.alternateKeysListItemWidth; height: s.alternateKeysListItemHeight
        Text { anchors.centerIn: parent; text: model.text; color: alt.ListView.isCurrentItem ? s.cTink : s.cText
            font.family: s.fontName; font.pixelSize: 52 * s.k }
    }
    alternateKeysListHighlight: Rectangle { color: s.cAmber }
    alternateKeysListBackground: Rectangle { color: s.cKey; border.color: s.cAmber; border.width: Math.max(1, 2 * s.k) }

    // word suggestions (not used for passwords)
    selectionListHeight: 85 * k
    selectionListDelegate: SelectionListItem {
        id: sel
        width: Math.max(selText.implicitWidth + 60 * s.k, 160 * s.k)
        Text { id: selText; anchors.centerIn: parent; text: display
            color: sel.ListView.isCurrentItem ? s.cAmber : s.cText; font.family: s.fontName; font.pixelSize: 40 * s.k }
    }
    selectionListHighlight: Item {}
    selectionListBackground: Rectangle { color: s.cFunc }

    navigationHighlight: Rectangle { color: "transparent"; border.color: s.cAmber; border.width: 4 * s.k }
}
