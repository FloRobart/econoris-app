/*
 * Service worker of the push notifications of the browsers.
 *
 * The server of Econoris sends the reminders to note the expenses and the notification of the end of
 * the month (econoris-api, notification_messages). This worker shows them, even when every tab of
 * Econoris is closed, and opens Econoris when the user taps one of them.
 *
 * Its scope is "push/", where no page of the application lives: it never handles the requests of the
 * application, which works exactly as without it. Registered by WebPushService (web_push_service_browser.dart).
 */

/*===========*/
/* CONSTANTS */
/*===========*/
/* The application: the folder above the one of this worker */
const APP_URL = new URL('../', self.location.href);

const ICON_URL = new URL('icons/Icon-192.png', APP_URL).href;

/* Shown in the status bar of Android: white on a transparent background */
const BADGE_URL = new URL('icons/Notification-badge-96.png', APP_URL).href;

/* Shown when a message of the server cannot be read: the browsers require a notification for each message */
const FALLBACK_MESSAGE = {
    tag: 'reminder',
    title: 'Pensez à noter vos dépenses',
    body: 'Une minute suffit pour garder votre budget à jour.',
    url: APP_URL.href,
};

/*===========*/
/* LIFECYCLE */
/*===========*/
self.addEventListener('install', () => {
    /* A new version replaces the previous one right away: this worker keeps nothing in cache */
    self.skipWaiting();
});

self.addEventListener('activate', (event) => {
    event.waitUntil(self.clients.claim());
});

/*===============*/
/* NOTIFICATIONS */
/*===============*/
self.addEventListener('push', (event) => {
    const message = readMessage(event);

    event.waitUntil(
        self.registration.showNotification(message.title, {
            body: message.body,

            /* A notification replaces the previous one with the same tag, instead of piling up with it */
            tag: message.tag,
            icon: ICON_URL,
            badge: BADGE_URL,
            lang: 'fr',
            data: { url: toApplicationUrl(message.url) },
        }),
    );
});

self.addEventListener('notificationclick', (event) => {
    event.notification.close();

    const url = event.notification.data?.url ?? APP_URL.href;
    event.waitUntil(openApplication(url));
});

/*===========*/
/* UTILITIES */
/*===========*/
/**
 * Reads the message sent by the server: { tag, title, body, url }.
 * @param {PushEvent} event
 * @returns {{tag: string, title: string, body: string, url: string}}
 */
function readMessage(event) {
    if (!event.data) {
        return FALLBACK_MESSAGE;
    }

    try {
        const message = event.data.json();

        const isReadable = typeof message.title === 'string' && typeof message.body === 'string';
        if (!isReadable) {
            return FALLBACK_MESSAGE;
        }

        return { ...FALLBACK_MESSAGE, ...message };
    } catch {
        return FALLBACK_MESSAGE;
    }
}

/**
 * The page to open when the user taps the notification: always a page of Econoris.
 * @param {string} url Address sent by the server, "/" for the home page
 * @returns {string}
 */
function toApplicationUrl(url) {
    try {
        const applicationUrl = new URL(url, APP_URL);

        if (applicationUrl.origin === self.location.origin) {
            return applicationUrl.href;
        }
    } catch {
        /* An invalid address opens the home page */
    }

    return APP_URL.href;
}

/**
 * Shows the tab of Econoris already open, or opens a new one.
 * @param {string} url Page to open when no tab of Econoris is open
 */
async function openApplication(url) {
    /* The pages of the application are outside the scope of this worker: it does not control them */
    const windowClients = await self.clients.matchAll({ type: 'window', includeUncontrolled: true });

    const applicationTab = windowClients.find((client) => client.url.startsWith(APP_URL.href));
    if (applicationTab) {
        return applicationTab.focus();
    }

    return self.clients.openWindow(url);
}
