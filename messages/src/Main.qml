import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("Kirigami Inline messages")

  pageStack.initialPage: Kirigami.Page {
    ColumnLayout {
      anchors.left: parent.left
      anchors.right: parent.right

      // Kirigami.InlineMessage {
      //   id: inlineMessage

      //   Layout.fillWidth: true
      //   text: KI18n.i18n("Hello! I'm a simple inline message!")
      // }

      // QQC2.Button {
      //   text: KI18n.i18n("Show inline message!")
      //   onClicked: inlineMessage.visible = !inlineMessage.visible
      // }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Hello! Let me tell you something interesting!")
        type: Kirigami.MessageType.Information
        visible: true
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Hey! Let me tell you something positive!")
        type: Kirigami.MessageType.Positive
        visible: true
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Hmm.. You should keep this in mind!")
        type: Kirigami.MessageType.Warning
        visible: true
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Argh!!! Something went wrong!")
        type: Kirigami.MessageType.Error
        visible: true
      }

      Kirigami.Separator {
        Layout.fillWidth: true
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Check out <a href=\"https://kde.org\">KDE's website!</a>")
        visible: true

        onLinkActivated: function (clickedLink) {
          Qt.openUrlExternally(clickedLink)
        }
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Look at my customized icon!")
        icon.name: "actor"
        visible: true
      }

      Kirigami.InlineMessage {
        id: actionsMessage

        Layout.fillWidth: true
        visible: true

        readonly property string initialText: "Something is hiding around here..."
        text: initialText

        actions: [
          Kirigami.Action {
            enabled: actionsMessage.text == actionsMessage.initialText
            icon.name: "list-add"
            text: KI18n.i18n("Add text")

            onTriggered: {
              actionsMessage.text = actionsMessage.initialText + " Peekaboo!"
            }
          },
          Kirigami.Action {
            enabled: actionsMessage.text != actionsMessage.initialText
            icon.name: "list-remove"
            text: KI18n.i18n("Reset text")

            onTriggered: {
              actionsMessage.text = actionsMessage.initialText
            }
          }
        ]
      }

      Kirigami.InlineMessage {
        Layout.fillWidth: true
        text: KI18n.i18n("Please don't dismiss me...")
        showCloseButton: true
        visible: true
      }
    }
  }
}
