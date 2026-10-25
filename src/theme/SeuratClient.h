#pragma once

#include <QDBusServiceWatcher>
#include <QMap>
#include <QObject>
#include <QString>

#include "ColorSet.h"

class QDBusPendingCallWatcher;

class SeuratClient : public QObject
{
    Q_OBJECT

public:
    explicit SeuratClient(QObject *parent = nullptr);

    bool available() const { return m_available; }
    const ColorSet &colors() const { return m_colors; }

signals:
    void changed();

private slots:
    void onSchemeChanged(const QMap<QString, uint> &scheme);

private:
    void fetch();
    void onReply(QDBusPendingCallWatcher *watcher);
    void onOwnerChanged(const QString &name, const QString &oldOwner, const QString &newOwner);
    void apply(const QMap<QString, uint> &scheme);

    QDBusServiceWatcher m_watcher;
    ColorSet m_colors = {};
    uint m_serial = 0;
    bool m_available = false;
};
