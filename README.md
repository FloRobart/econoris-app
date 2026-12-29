# Econoris

Econoris est une application mobile de gestion de budget personnel.

## Configuration des environnements

L'application charge la configuration dans cet ordre de priorite:

1. Fichier `.env` optionnel servi au runtime chargé par `flutter_dotenv`
2. Valeurs de compilation via `--dart-define`
3. Valeurs de fallback dans le code

Variables supportees:

- `APP_NAME`
- `AUTH_URL`
- `DATA_URL`
- `LOCALIZATION`

### Android : valeurs de production dans le code

La release Android est construite sans `--dart-define`, par la CI comme par F-Droid,
qui la recompile depuis le code source. Les valeurs de fallback de
`lib/config/app_config.dart` sont donc celles de la production.

Pour viser les services locaux depuis un téléphone ou un émulateur :

```bash
flutter run --dart-define-from-file=.env
```

### Web: override au runtime via `.env`

1. Copier `.env.example`, prérempli avec les valeurs de production, vers `.env`
2. Modifier les valeurs selon l'environnement cible. En développement, viser les API locales :

    ```bash
    AUTH_URL=http://localhost:26001
    DATA_URL=http://localhost:26002
    ```

3. Build/deployer l'app web normalement

Le fichier `.env` est lu au demarrage (requete sur `/assets/.env`) et permet de
changer les URLs sans recompiler le code Dart. Il est servi à tous les visiteurs : ne jamais
y mettre de valeur privée.

En production, le navigateur ne peut appeler que les adresses autorisées par la
`Content-Security-Policy` de nginx (`connect-src`). Elles sont dans leur propre fichier,
`nginx-api-sources.conf`, dont l'image contient une version par défaut avec les adresses de
production. Changer `AUTH_URL` ou `DATA_URL` ne demande donc pas de nouvelle image : il suffit de
monter une autre version de ce fichier sur `/etc/nginx/conf.d/api-sources.conf`.
[econoris-wrapper](https://github.com/FloRobart/econoris-wrapper) la génère à chaque déploiement.
En local, `http://localhost` est toujours autorisé.

## Notifications

Deux types de notifications, réglés dans **Profil > Notifications**. Les réglages sont
enregistrés par l'API : les mêmes pour tous les appareils de l'utilisateur.

- **Rappels pour noter ses dépenses** : lundi et vendredi à 13:00 par défaut. Les jours,
  l'heure et la fréquence (toutes les semaines, ou une semaine sur 2, 3 ou 4) se changent.
- **Fin du mois financier** : l'argent disponible, 5 à 10 jours avant la prochaine
  paie (7 par défaut), à l'heure des rappels, une seule fois par mois.

| Plateforme | Fonctionnement |
|---|---|
| Android | Notifications locales (`flutter_local_notifications`), planifiées par l'application elle-même : ni Firebase ni services Google, donc compatible F-Droid. WorkManager les planifie à nouveau en arrière-plan, environ toutes les 12 heures quand le réseau est disponible, et Android après un redémarrage. |
| Web (PC, Android, iPhone une fois Econoris ajouté à l'écran d'accueil) | Web Push : le navigateur s'abonne avec la clé VAPID de l'API, qui envoie les notifications à l'heure du fuseau horaire de l'utilisateur. Le service worker est `web/push/econoris_push_sw.js`, dans son propre dossier : il ne gère aucune requête de l'application. |
| Linux, Windows, macOS natifs | Pas de notifications : l'écran des notifications l'explique, et les réglages restent modifiables. |

À savoir :

- Android utilise des alarmes inexactes, sans la permission `SCHEDULE_EXACT_ALARM` : un rappel
  peut arriver quelques minutes après l'heure choisie.
- Les textes des notifications et le calcul du mois financier existent deux fois : dans
  l'application (`lib/domain/models/notifications/notification_messages.dart`,
  `FinancialDate`) pour Android, et dans l'API pour les navigateurs. Une modification doit être
  faite aux deux endroits.
- L'icône de la barre d'état (`ic_stat_econoris.png`) est le logo en blanc, avec ses traits
  noirs découpés : Android ne garde que sa forme. Après un changement du logo, la refaire avec
  `python3 scripts/generate_notification_icon.py` (il faut Pillow).
- Les versions release gardent ce dont les notifications planifiées ont besoin grâce à
  `android/app/proguard-rules.pro` et `android/app/src/main/res/raw/keep.xml`.

## Publication Android

La CI publie l'APK signé sur les GitHub Releases, puis Google Play si ses secrets
existent. F-Droid reprend ce même APK tout seul, une fois l'application inscrite.
Les étapes à faire une seule fois, et les commandes, sont dans [PUBLICATION.md](PUBLICATION.md).

La fiche de l'application (textes, icône, captures d'écran) est dans
`fastlane/metadata/android/`, où F-Droid la lit.
