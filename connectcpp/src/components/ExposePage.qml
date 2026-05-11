import org.kde.kirigami as Kirigami
import org.kde.tutorial.components
import org.kde.ki18n

Kirigami.Page {
  title: KI18n.i18n("Exposing to QML Tutorial")

  header: Kirigami.Heading {
    text: Backend.introductionText
  }
}
