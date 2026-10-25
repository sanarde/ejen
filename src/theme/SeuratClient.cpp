#include "SeuratClient.h"

#include <QDBusConnection>
#include <QDBusMessage>
#include <QDBusMetaType>
#include <QDBusPendingCall>
#include <QDBusPendingCallWatcher>
#include <QDBusPendingReply>

namespace {

constexpr auto service = "org.nuros.sanar.seurat";
constexpr auto objectPath = "/org/nuros/sanar/seurat";
constexpr auto interface = "org.nuros.sanar.Seurat";

struct Role {
    const char *name;
    QRgb ColorSet::*member;
};

const Role roles[] = {
    {"surface_dim", &ColorSet::desk},
    {"background", &ColorSet::background},
    {"surface_container_lowest", &ColorSet::surfaceLowest},
    {"surface_container_low", &ColorSet::surfaceLow},
    {"surface_container", &ColorSet::surface},
    {"surface_container_high", &ColorSet::surfaceHigh},
    {"surface_container_highest", &ColorSet::surfaceHighest},
    {"on_surface", &ColorSet::onSurface},
    {"on_surface_variant", &ColorSet::onSurfaceVariant},
    {"outline", &ColorSet::outline},
    {"outline_variant", &ColorSet::outlineVariant},
    {"primary", &ColorSet::primary},
    {"on_primary", &ColorSet::onPrimary},
    {"primary_container", &ColorSet::primaryContainer},
    {"on_primary_container", &ColorSet::onPrimaryContainer},
    {"secondary_container", &ColorSet::secondaryContainer},
    {"on_secondary_container", &ColorSet::onSecondaryContainer},
    {"tertiary", &ColorSet::tertiary},
    {"tertiary_container", &ColorSet::tertiaryContainer},
    {"on_tertiary_container", &ColorSet::onTertiaryContainer},
    {"error_container", &ColorSet::errorContainer},
    {"on_error_container", &ColorSet::onErrorContainer},
};

}

SeuratClient::SeuratClient(QObject *parent)
    : QObject(parent)
    , m_watcher(QString::fromLatin1(service), QDBusConnection::sessionBus(),
                QDBusServiceWatcher::WatchForOwnerChange)
{
    qDBusRegisterMetaType<QMap<QString, uint>>();
    connect(&m_watcher, &QDBusServiceWatcher::serviceOwnerChanged, this, &SeuratClient::onOwnerChanged);
    if (!QDBusConnection::sessionBus().connect(QString::fromLatin1(service), QString::fromLatin1(objectPath),
                                               QString::fromLatin1(interface), QStringLiteral("SchemeChanged"),
                                               this, SLOT(onSchemeChanged(QMap<QString,uint>))))
        qWarning("Cannot subscribe to Seurat scheme changes");
    fetch();
}

void SeuratClient::fetch()
{
    QDBusMessage call = QDBusMessage::createMethodCall(QString::fromLatin1(service),
                                                       QString::fromLatin1(objectPath),
                                                       QString::fromLatin1(interface),
                                                       QStringLiteral("GetScheme"));
    call.setAutoStartService(false);
    auto *watcher = new QDBusPendingCallWatcher(QDBusConnection::sessionBus().asyncCall(call), this);
    watcher->setProperty("serial", m_serial);
    connect(watcher, &QDBusPendingCallWatcher::finished, this, &SeuratClient::onReply);
}

void SeuratClient::onReply(QDBusPendingCallWatcher *watcher)
{
    const QDBusPendingReply<QMap<QString, uint>> reply = *watcher;
    watcher->deleteLater();
    if (watcher->property("serial").toUInt() != m_serial)
        return;
    apply(reply.isError() ? QMap<QString, uint>() : reply.value());
}

void SeuratClient::onOwnerChanged(const QString &, const QString &, const QString &newOwner)
{
    ++m_serial;
    if (newOwner.isEmpty())
        apply({});
    else
        fetch();
}

void SeuratClient::onSchemeChanged(const QMap<QString, uint> &scheme)
{
    ++m_serial;
    apply(scheme);
}

void SeuratClient::apply(const QMap<QString, uint> &scheme)
{
    ColorSet colors = {};
    bool complete = true;
    for (const Role &role : roles) {
        const auto it = scheme.constFind(QString::fromLatin1(role.name));
        if (it == scheme.constEnd()) {
            if (!scheme.isEmpty())
                qWarning("Seurat scheme has no role %s", role.name);
            complete = false;
            break;
        }
        colors.*role.member = *it | 0xff000000;
    }
    m_available = complete;
    if (complete)
        m_colors = colors;
    emit changed();
}
