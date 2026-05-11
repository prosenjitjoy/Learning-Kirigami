import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 400
  height: 300

  title: KI18n.i18n("Hello Kirigami")

  pageStack.initialPage: Kirigami.Page {
    QQC2.Label {
      anchors.centerIn: parent
      text: KI18n.i18n("Hello World")
    }
  }
}
