#include <KAboutData>
#include <KIconTheme>
#include <KLocalizedQmlContext>
#include <KLocalizedString>
#include <QGuiApplication>
#include <QIcon>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>

int main(int argc, char* argv[]) {
    KIconTheme::initTheme();
    KLocalizedString::setApplicationDomain("tutorial");
    QGuiApplication::setOrganizationName(QStringLiteral("KDE"));
    QGuiApplication::setOrganizationDomain(QStringLiteral("kde.org"));
    QGuiApplication::setApplicationName(QStringLiteral("Kirigami Tutorial"));
    QGuiApplication::setWindowIcon(QIcon::fromTheme(QStringLiteral("kde")));

    QGuiApplication app(argc, argv);
    QQuickStyle::setStyle(QStringLiteral("org.kde.breeze"));

    if (qEnvironmentVariableIsEmpty("QT_QUICK_CONTROLS_STYLE")) {
        QQuickStyle::setStyle(QStringLiteral("org.kde.desktop"));
    }

    KAboutData aboutData(
        QStringLiteral("addonsexample"), i18nc("@title:window", "Addons Example"),
                         QStringLiteral("1.0"),
                         i18nc("@info", "This program shows how to use Kirigami Addons"),
                         KAboutLicense::GPL, QStringLiteral("(C) 2026"),
                         i18nc("@info", "Optional text shown in the About"),
                         QStringLiteral("https://kde.org"));

    aboutData.addAuthor(i18nc("@info:credit", "John Doe"),
                        i18nc("@info:credit", "Maintainer"));

    KAboutData::setApplicationData(aboutData);

    QQmlApplicationEngine engine;

    engine.rootContext()->setContextObject(new KLocalizedQmlContext(&engine));
    engine.loadFromModule("org.kde.tutorial", "Main");

    if (engine.rootObjects().isEmpty()) {
        return -1;
    }

    return app.exec();
}
