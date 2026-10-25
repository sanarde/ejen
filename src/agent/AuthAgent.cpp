#include "AuthAgent.h"

#include <QCoreApplication>
#include <QVariantMap>

#include <polkitqt1-subject.h>

#include <pwd.h>
#include <unistd.h>

namespace {

const char *objectPath = "/org/nuros/sanar/ejen/AuthenticationAgent";

QString userName(uid_t uid)
{
    const passwd *entry = getpwuid(uid);
    return entry ? QString::fromLocal8Bit(entry->pw_name) : QString::number(uid);
}

}

AuthAgent::AuthAgent(QObject *parent)
    : Listener(parent)
{
    const PolkitQt1::UnixSessionSubject subject(QCoreApplication::applicationPid());
    if (!registerListener(subject, objectPath)) {
        qWarning("Cannot register the polkit authentication agent");
        QMetaObject::invokeMethod(QCoreApplication::instance(), [] { QCoreApplication::exit(1); },
                                  Qt::QueuedConnection);
    }
}

void AuthAgent::initiateAuthentication(const QString &actionId,
                                       const QString &message,
                                       const QString &iconName,
                                       const PolkitQt1::Details &details,
                                       const QString &cookie,
                                       const PolkitQt1::Identity::List &identities,
                                       PolkitQt1::Agent::AsyncResult *result)
{
    PolkitQt1::Identity::List users;
    QStringList names;
    int current = 0;
    for (PolkitQt1::Identity identity : identities) {
        if (!identity.toString().startsWith(u"unix-user:"))
            continue;
        const uid_t uid = identity.toUnixUserIdentity().uid();
        if (uid == getuid())
            current = users.size();
        users.append(identity);
        names.append(userName(uid));
    }

    if (m_result || users.isEmpty()) {
        result->setError(m_result ? "Another authentication is in progress" : "No usable identity");
        result->setCompleted();
        return;
    }

    m_result = result;
    m_cookie = cookie;
    m_actionId = actionId;
    m_message = message;
    m_iconName = iconName;
    m_identities = users;
    m_names = names;
    m_index = current;
    m_details.clear();
    for (const QString &key : details.keys()) {
        if (key.startsWith(u"polkit."))
            continue;
        m_details.append(QVariantMap{{"key", key}, {"value", details.lookup(key)}});
    }
    startSession();
}

bool AuthAgent::initiateAuthenticationFinish()
{
    return true;
}

void AuthAgent::cancelAuthentication()
{
    cancel();
}

void AuthAgent::setIdentityIndex(int index)
{
    if (!m_result || index == m_index || index < 0 || index >= m_identities.size())
        return;
    m_session->disconnect(this);
    m_session->cancel();
    m_session->deleteLater();
    m_index = index;
    m_failed = false;
    startSession();
}

void AuthAgent::respond(const QString &response)
{
    if (!m_session)
        return;
    m_failed = false;
    m_info.clear();
    m_prompt.clear();
    emit changed();
    m_session->setResponse(response);
}

void AuthAgent::cancel()
{
    if (!m_result)
        return;
    m_cancelled = true;
    if (m_session)
        m_session->cancel();
    else
        finish();
}

void AuthAgent::startSession()
{
    m_prompt.clear();
    m_info.clear();
    m_session = new PolkitQt1::Agent::Session(m_identities.at(m_index), m_cookie, m_result, this);
    connect(m_session, &PolkitQt1::Agent::Session::request, this, &AuthAgent::onRequest);
    connect(m_session, &PolkitQt1::Agent::Session::showInfo, this, &AuthAgent::onInfo);
    connect(m_session, &PolkitQt1::Agent::Session::completed, this, &AuthAgent::onCompleted);
    emit changed();
    m_session->initiate();
}

void AuthAgent::onRequest(const QString &prompt, bool echo)
{
    m_prompt = prompt;
    m_echo = echo;
    emit changed();
}

void AuthAgent::onInfo(const QString &text)
{
    m_info = text;
    emit changed();
}

void AuthAgent::onCompleted(bool gainedAuthorization)
{
    m_session->deleteLater();
    m_session = nullptr;
    if (gainedAuthorization || m_cancelled) {
        finish();
        return;
    }
    m_failed = true;
    startSession();
}

void AuthAgent::finish()
{
    m_result->setCompleted();
    m_result = nullptr;
    m_cancelled = false;
    m_failed = false;
    m_prompt.clear();
    m_info.clear();
    emit changed();
}
