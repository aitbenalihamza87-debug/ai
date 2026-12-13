# Sécurité — Ait Tamnat (boutique de la coopérative)

**Type :** site statique (HTML/CSS/JS, sans serveur), commandes par WhatsApp ou Gmail, sans paiement en ligne · **Note : 6,5/10** · **Livrable : non (pas encore)**

Standard appliqué : `securite-site-pro` (socle commun + fiche site statique + fiche paiement), révision du 17/10/2026.

## Résumé

Le **code** est conforme sur tous les points : en-têtes complets et identiques sur Netlify, Cloudflare et Vercel, aucune injection possible, aucun secret, aucun script tiers, destinataires des commandes figés et validés. Le site est sauvegardé dans un dépôt GitHub privé. La note reste sous le seuil à cause de points **hors code** qui bloquent la livraison : mentions légales non remplies, aucun moyen indiqué pour exercer ses droits sur ses données, droit de rétractation non mentionné. Une fois ces points traités, la note attendue est **10/10**.

## Contrôles

| # | Contrôle | Statut | Preuve / remarque |
|---|---|---|---|
| S1 | HTTPS partout | ❓ | Site pas encore en ligne. Netlify, Cloudflare Pages et Vercel fournissent HTTPS automatiquement ; `upgrade-insecure-requests` dans la CSP. À vérifier sur l'URL finale. |
| S2 | HSTS | ✅ | `max-age=63072000` dans `_headers` et `vercel.json` (corrigé : `includeSubDomains; preload` retirés). |
| S3 | CSP | ✅ | `default-src 'self'`, `script-src 'self'` sans inline, `object-src 'none'`, `base-uri 'none'`, `connect-src 'none'`, `form-action 'none'`, **Trusted Types** (`require-trusted-types-for 'script'; trusted-types ait-icons`) ; identique dans les 6 sources (`check_headers.py`, `outils/verifier-entetes.py`). |
| S4 | Anti-iframe | ✅ | `frame-ancestors 'none'` + `X-Frame-Options: DENY`. |
| S5 | nosniff | ✅ | `X-Content-Type-Options: nosniff`. |
| S6 | Referrer-Policy | ✅ | `strict-origin-when-cross-origin`. |
| S7 | Permissions-Policy | ✅ | Caméra, micro, géolocalisation, paiement et USB désactivés. |
| S8 | Isolation | ✅ | `Cross-Origin-Opener-Policy: same-origin`, `Cross-Origin-Resource-Policy: same-origin`. |
| S9 | Pas d'injection HTML | ✅ | `scan_risques.py` : aucun `innerHTML`/`eval`/`document.write`. Tout l'affichage passe par `h()` + nœuds texte (`public/assets/js/app.js`, fonction `h`) ; les icônes SVG analysées sont des chaînes constantes (fonction `icon`). En plus, Trusted Types : le navigateur refuse toute chaîne transformée en HTML hors de la règle `ait-icons`, qui n'accepte que les icônes du site. Testé : `insertAdjacentHTML` et la création d'une autre règle sont bloqués. |
| S10 | URL construites sûres | ✅ | Routes validées par liste blanche et regex (`app.js:424-436`) ; liens Gmail, mailto et `wa.me` encodés avec `encodeURIComponent`, destinataires validés (`EMAIL_PATTERN`, `WHATSAPP_OK`). Aucune redirection lue dans l'URL. |
| S11 | Liens externes | ✅ | Seul candidat du scan, `app.js:883` : onglet vide, `opener = null`, puis `location.replace`, donc isolé. Lien WhatsApp de la page Contact en `rel="noopener noreferrer"`. |
| S12 | Aucun secret | ✅ | `scan_risques.py` : aucun. |
| S13 | Fichiers non publiés | ✅ | Seul `public/` est publié : pas de `.env`, d'archive, de sauvegarde ni de `.git`. Les documents internes (`GUIDE.md`, `SECURITE.md`, `README.md`) restent hors du site. |
| S14 | Scripts tiers | ✅ | Aucun : polices Fraunces et Nunito auto-hébergées. |
| S15 | Validation | ✅ | Longueurs bornées, caractères invisibles retirés, nom, pays (liste fermée) et téléphone international validés, tous les champs obligatoires (fonction `validateCustomer`). Liens et e-mails refusés dans la ville, l'adresse et la remarque ; numéros de téléphone refusés dans la remarque. Pas de serveur : rien d'autre à valider. |
| S16 | Anti-spam | ✅ | Champ piège + délai de 15 s. Le site n'envoie aucun e-mail lui-même : c'est le client qui envoie depuis son WhatsApp ou sa messagerie, le site ne peut donc pas servir de relais de spam. |
| S17 | Destinataire figé | ✅ | Numéro WhatsApp et e-mail fixés dans `data.js` et validés ; rien n'est lu depuis la page. L'e-mail est écrit en deux morceaux autour du `@` pour échapper aux robots collecteurs d'adresses. |
| S18 | Données minimales | ✅ | Nom, téléphone, ville, adresse, remarque : le strict nécessaire pour livrer. |
| S19 | Comptes au nom du client | ❓ | Hébergeur et domaine pas encore choisis. |
| S20 | Double authentification | ❓ | Idem. |
| S21 | Sauvegarde | ⚠ | Dépôt GitHub **privé** `aitbenalihamza87-debug/ait-tamnat-site`, mais la copie locale a des commits non envoyés (`git status` : « ahead »). Faire `git push` pour que la sauvegarde soit à jour. |
| S22 | Mises à jour | ✅ | Aucune dépendance logicielle (ni npm, ni CMS). |
| S23 | Domaine | ❓ | Pas encore de domaine. |
| S24 | Mentions légales | ❌ moyen | Dénomination, forme juridique et responsable de la publication remplis (carte de visite du gérant). Restent « à compléter » : immatriculation, ICE, hébergeur et CNDP (`public/assets/js/config.js`, bloc `legal`). Rien n'est inventé. |
| S25 | Confidentialité | ❌ moyen | Texte désormais exact sur le stockage (corrigé, 3 langues). Manquent : la manière d'exercer ses droits d'accès et de suppression (ligne retirée à la demande du propriétaire tant que le contact n'est pas connu) et la déclaration CNDP (loi 09-08). |
| S26 | Cookies et traceurs | ✅ | Aucun cookie ni traceur : pas de bannière nécessaire. |
| S27 | security.txt | ❌ faible | Volontairement non ajouté : il exposerait l'e-mail en clair aux robots collecteurs d'adresses. |
| ST1-ST3 | CSP stricte, `connect-src`/`form-action` à `'none'` | ✅ | Voir S3. |
| ST4 | Routage | ✅ | Voir S10. |
| ST5 | Stockage local revalidé | ✅ | Panier relu et revalidé contre le catalogue (`app.js:201`) ; aucun prix stocké. |
| ST6 | Données personnelles temporaires | ✅ | Message de commande en `sessionStorage` (effacé à la fermeture de l'onglet) ; désormais annoncé dans la politique de confidentialité. |
| ST7 | Envoi des commandes | ✅ | WhatsApp, Gmail ou autre messagerie, destinataire fixe ; commandes confirmées par téléphone, ce qui est annoncé au client. |
| ST8 | Cache | ✅ | JS et CSS revérifiés à chaque visite (`max-age=0, must-revalidate`) : un correctif apparaît tout de suite ; le numéro `?v=` de `index.html` est augmenté à chaque version. Photos 1 jour, polices 1 an. Identique dans `_headers` et `vercel.json`. |
| ST9 | Polices locales | ✅ | `public/assets/fonts/`. |
| PA1-PA5 | Paiement en ligne | ➖ | Aucun paiement en ligne, aucun prix affiché. |
| PA6 | Commandes non authentifiées | ✅ | Confirmation téléphonique annoncée sur le site et dans le message. |
| PA7 | Conditions de vente | ❌ moyen | Page présente, mais aucune mention du droit de rétractation (loi 31-08, vente à distance) ni de ses exceptions pour les produits alimentaires ouverts. À rédiger par la coopérative. |
| PA8 | Données de facturation | ➖ | Le site n'en conserve aucune. |

## Corrections appliquées

- Révision du 17/10/2026 :
  - CSP (6 sources) : Trusted Types ajouté ; `app.js`, fonction `icon` : règle `ait-icons` limitée aux icônes du site.
  - `hebergement/nginx/site.conf` : `ssl_protocols TLSv1.2 TLSv1.3` dans les deux blocs HTTPS.
  - `Dockerfile` : image `nginx:stable-alpine` (correctifs récupérés à chaque reconstruction) au lieu de `nginx:1.27-alpine`.
  - Formulaire : liens, e-mails et numéros refusés dans la remarque ; liens refusés dans la ville et l'adresse.
- `public/_headers`, `vercel.json` : HSTS ramené à `max-age=63072000`. `includeSubDomains; preload` est sans effet sur une adresse Netlify ou Vercel, et deviendrait risqué sur un domaine dont un sous-domaine n'a pas HTTPS.
- `public/assets/js/i18n.js` (FR, EN, ES) : politique de confidentialité rendue exacte. Les coordonnées restent dans l'onglet le temps de préparer le message, puis s'effacent.
- `public/index.html` : numéro de version `?v=20`, pour que les visiteurs reçoivent ces corrections.
- Réorganisation : le site publié est isolé dans `public/` ; les guides et ce rapport ne sont plus mis en ligne.
- Coordonnées isolées dans `public/assets/js/config.js` ; code et styles inutilisés supprimés.
- Mobile : testé de 320 à 375 px (11 pages, parcours d'achat complet) ; zones tactiles du fil d'Ariane et des langues agrandies ; en-tête sur une ligne jusqu'à 320 px.
- Plus tôt dans la même session : faux message « Gmail bloqué » corrigé, ouverture de Gmail et WhatsApp isolée de la boutique.

## Reste à faire

| Point | Qui | Action |
|---|---|---|
| S24 mentions légales | Coopérative | Remplir le bloc `legal` de `public/assets/js/config.js`. |
| S25 droits et CNDP | Coopérative | Indiquer comment exercer ses droits (e-mail ou WhatsApp) et le numéro de déclaration CNDP. |
| PA7 rétractation | Coopérative | Ajouter le droit de rétractation et ses exceptions dans les conditions de vente. |
| S27 security.txt | Développeur | Ajouter `/.well-known/security.txt` une fois l'e-mail connu. |
| S21 sauvegarde | Développeur | `git push` des commits locaux vers GitHub. |
| S1, S19, S20, S23 | Développeur + coopérative | À la mise en ligne : lancer `check_headers.py https://<url>`, mettre les comptes au nom de la coopérative, activer la 2FA, sécuriser le domaine. |

## Checklist de remise au client

- [ ] Le site est en ligne en HTTPS, en-têtes vérifiés sur l'URL réelle (`check_headers.py https://…`)
- [ ] Le client est propriétaire du domaine, de l'hébergement et des comptes liés
- [ ] 2FA activée sur chaque compte d'administration
- [ ] Mots de passe transmis par un canal sûr, puis changés par le client
- [x] Sauvegarde en place et emplacement connu du client (dépôt GitHub privé `ait-tamnat-site` ; à transférer à la coopérative ou à lui partager)
- [ ] Mentions légales et politique de confidentialité complètes et exactes
- [ ] Coordonnées de réception des commandes testées de bout en bout (WhatsApp et Gmail)
- [ ] Qui fait les mises à jour, et à quelle fréquence, est écrit
- [x] Le rapport `SECURITE.md` est remis au client
