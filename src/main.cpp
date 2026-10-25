#include <QFont>
#include <QFontDatabase>
#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <libintl.h>

#include <clocale>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("sanar-ejen");
    app.setApplicationVersion(PROJECT_VERSION);
    app.setDesktopFileName("org.nuros.sanar.ejen");
    app.setQuitOnLastWindowClosed(false);

    setlocale(LC_MESSAGES, "");
    bindtextdomain("sanar-ejen", LOCALEDIR);
    bind_textdomain_codeset("sanar-ejen", "UTF-8");

    QFontDatabase::addApplicationFont(":/fonts/MaterialSymbolsRounded.ttf");
    QFontDatabase::addApplicationFont(":/fonts/MaterialSymbolsRoundedFilled.ttf");
    const int textFont = QFontDatabase::addApplicationFont(":/fonts/RobotoFlex.ttf");
    app.setFont(QFont(QFontDatabase::applicationFontFamilies(textFont).value(0)));

    QQmlApplicationEngine engine;
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, [] { QCoreApplication::exit(1); }, Qt::QueuedConnection);
    engine.loadFromModule("Sanar.Ejen", "Main");

    return app.exec();
}
