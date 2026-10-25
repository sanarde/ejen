#pragma once

#include <QList>
#include <QObject>
#include <QString>
#include <QStringList>
#include <QVariantList>
#include <QtQml/qqmlregistration.h>

#include <polkitqt1-agent-listener.h>
#include <polkitqt1-details.h>
#include <polkitqt1-identity.h>

class AuthAgent : public PolkitQt1::Agent::Listener
{
    Q_OBJECT
    QML_NAMED_ELEMENT(Agent)
    QML_SINGLETON
    Q_PROPERTY(bool active READ active NOTIFY changed FINAL)
    Q_PROPERTY(QString actionId READ actionId NOTIFY changed FINAL)
    Q_PROPERTY(QString message READ message NOTIFY changed FINAL)
    Q_PROPERTY(QString iconName READ iconName NOTIFY changed FINAL)
    Q_PROPERTY(QVariantList details READ details NOTIFY changed FINAL)
    Q_PROPERTY(QStringList identities READ identities NOTIFY changed FINAL)
    Q_PROPERTY(int identityIndex READ identityIndex WRITE setIdentityIndex NOTIFY changed FINAL)
    Q_PROPERTY(QString prompt READ prompt NOTIFY changed FINAL)
    Q_PROPERTY(bool echo READ echo NOTIFY changed FINAL)
    Q_PROPERTY(QString info READ info NOTIFY changed FINAL)
    Q_PROPERTY(bool failed READ failed NOTIFY changed FINAL)

public:
    explicit AuthAgent(QObject *parent = nullptr);

    bool active() const { return m_result != nullptr; }
    QString actionId() const { return m_actionId; }
    QString message() const { return m_message; }
    QString iconName() const { return m_iconName; }
    QVariantList details() const { return m_details; }
    QStringList identities() const { return m_names; }
    int identityIndex() const { return m_index; }
    QString prompt() const { return m_prompt; }
    bool echo() const { return m_echo; }
    QString info() const { return m_info; }
    bool failed() const { return m_failed; }
    void setIdentityIndex(int index);

    Q_INVOKABLE void respond(const QString &response);
    Q_INVOKABLE void cancel();

public Q_SLOTS:
    void initiateAuthentication(const QString &actionId,
                                const QString &message,
                                const QString &iconName,
                                const PolkitQt1::Details &details,
                                const QString &cookie,
                                const PolkitQt1::Identity::List &identities,
                                PolkitQt1::Agent::AsyncResult *result) override;
    bool initiateAuthenticationFinish() override;
    void cancelAuthentication() override;

signals:
    void changed();

private:
    void startSession();
    void onRequest(const QString &prompt, bool echo);
    void onInfo(const QString &text);
    void onCompleted(bool gainedAuthorization);
    void finish();

    PolkitQt1::Agent::AsyncResult *m_result = nullptr;
    PolkitQt1::Agent::Session *m_session = nullptr;
    PolkitQt1::Identity::List m_identities;
    QStringList m_names;
    QString m_cookie;
    QString m_actionId;
    QString m_message;
    QString m_iconName;
    QVariantList m_details;
    QString m_prompt;
    QString m_info;
    int m_index = 0;
    bool m_echo = false;
    bool m_failed = false;
    bool m_cancelled = false;
};
