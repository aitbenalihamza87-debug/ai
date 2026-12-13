# Boutique Ait Tamnat

> **Vous êtes le propriétaire ?** Lisez [GUIDE.md](GUIDE.md) : il explique en français simple ce qu'il faut remplir, comment mettre le site en ligne et faire les modifications courantes. Ce README est la fiche technique, pour les développeurs.

Site vitrine et boutique de la Coopérative Ait Tamnat (huile d'argan, soins, épicerie). **Site statique** : HTML, CSS et JavaScript, sans framework, sans dépendance, sans serveur ni base de données, sans étape de construction. Trois langues : français, anglais, espagnol. Les commandes partent par WhatsApp ou par e-mail, puis sont confirmées par téléphone ; il n'y a pas de paiement en ligne.

## Organisation

```
.
├── public/                  ← le site, tel qu'il est publié (seul ce dossier est mis en ligne)
│   ├── index.html           squelette de la page, règle de sécurité (CSP), ordre de chargement des scripts
│   ├── _headers             en-têtes de sécurité et de cache : la RÉFÉRENCE (lu par Netlify, Cloudflare Pages)
│   ├── .htaccess            les mêmes en-têtes pour Apache (hébergement mutualisé)
│   └── assets/
│       ├── js/
│       │   ├── config.js    ★ coordonnées et mentions légales de la coopérative
│       │   ├── data.js      ★ catégories et produits (en français)
│       │   ├── i18n.js      ★ textes de l'interface en FR / EN / ES, traductions des produits
│       │   └── app.js       fonctionnement : affichage, panier, commande, sécurité
│       ├── css/styles.css   apparence ; couleurs, polices, rayons et animations en tête (:root)
│       ├── img/             logo, icônes, photos des produits (p/00.jpg à p/37.jpg)
│       └── fonts/           polices Fraunces et Nunito (licence OFL), hébergées localement
├── hebergement/             configurations prêtes : nginx/ (VPS), caddy/ (VPS), docker/
├── outils/
│   └── verifier-entetes.py  vérifie que toutes les configurations (ou le site en ligne) ont les bons en-têtes
├── Dockerfile               image Nginx du site (voir HEBERGEMENT.md)
├── vercel.json              en-têtes pour Vercel (même contenu que public/_headers)
├── netlify.toml             indique à Netlify de publier public/
├── HEBERGEMENT.md           mise en ligne pas à pas : plateforme, mutualisé, VPS (Caddy, Nginx), Docker
├── GUIDE.md                 guide pour le propriétaire et la personne qui l'aide
├── SECURITE.md              rapport de sécurité et checklist de remise au client
└── README.md                ce fichier
```

Les fichiers marqués ★ sont les seuls qu'on modifie au quotidien.

## Je veux changer…

| … | Fichier | Remarque |
|---|---|---|
| un numéro, l'e-mail, l'adresse, Instagram, une mention légale | `public/assets/js/config.js` | L'e-mail est écrit en deux morceaux autour du `@` (protection contre les robots collecteurs). Une valeur mal formée est refusée et s'affiche « À compléter ». |
| un produit, une contenance, une photo, une catégorie | `public/assets/js/data.js` | La contenance va dans `label` : c'est elle qui figure dans la commande reçue. Nouvelle photo = nouveau nom de fichier. |
| un texte du site (dans les 3 langues) | `public/assets/js/i18n.js` | Modifier `fr`, `en` et `es`. Ne jamais renommer une clé (`heroTitle:`), seulement le texte. |
| la traduction d'un produit | `public/assets/js/i18n.js` → `CATALOG_TR` | Sinon le français s'affiche à la place. |
| une couleur, une police, l'arrondi des cartes | `public/assets/css/styles.css` → `:root` | Tout est en variables CSS. |
| le comportement (panier, formulaire, envoi) | `public/assets/js/app.js` | Lire « Règles à respecter » ci-dessous. |

## Fonctionnement du code

- **Chargement** : `index.html` charge dans l'ordre `config.js` (constante `STORE`), `data.js` (`CATEGORIES`, `PRODUCTS`), `i18n.js` (`LANGS`, `UI`, `CATALOG_TR`), puis `app.js`, qui lit ces constantes. Aucun autre fichier n'est chargé.
- **`app.js`** est découpé en sections commentées : utilitaires DOM, langue, catalogue, panier, composants, tiroir panier, recherche, routeur, pages, commande, événements. Chaque page est une fonction `viewXxx()` qui renvoie des éléments construits avec `h(tag, attributs, ...enfants)`.
- **Routage** : adresses en `#/…` (`#/boutique`, `#/produit/amlou`, `#/commande`, `#/merci/<référence>`). Chaque segment est vérifié par liste blanche ou expression régulière.
- **Commande** : le formulaire est validé, le message est rédigé (`orderMessage`), gardé le temps de l'onglet (`sessionStorage`), puis la page « merci » propose WhatsApp (`wa.me`) ou Gmail, ouverts dans un onglet isolé de la boutique.
- **Animations** : variables `--ease-*`, `--t-*` et `--move` en tête de `styles.css`. Quand le système demande moins d'animations, `--move` passe à 0 : les déplacements disparaissent, les fondus restent.

## Règles à respecter (sécurité)

La politique de sécurité (CSP, dans `index.html`, `_headers` et `vercel.json`) **bloque** volontairement ce qui suit. Ne pas l'assouplir sans raison sérieuse.

1. **Jamais `innerHTML`** (ni `insertAdjacentHTML`, `document.write`, `eval`) avec une donnée : construire avec `h()`, qui crée des nœuds texte.
2. **Pas de script ni de style inline** dans le HTML (`<script>…</script>`, `onclick=`, `style="…"`). En JavaScript, utiliser `element.style.setProperty()`, qui est autorisé.
3. **Pas de script, police ou image externe** (Google Analytics, Google Fonts, widgets…) : tout est hébergé dans `public/`. En ajouter un demande de modifier la CSP aux trois endroits **et**, pour un traceur, d'afficher une bannière de consentement.
4. **Toute valeur venant de l'adresse, du stockage local ou du formulaire est revalidée** avant usage (voir `loadCart`, `parseHash`, `readCustomer`).
5. **Les en-têtes restent identiques partout** : `public/_headers` fait référence ; les copies (`vercel.json`, `public/.htaccess`, `hebergement/nginx/securite.conf`, `hebergement/caddy/Caddyfile`, la `<meta>` CSP de `public/index.html`) sont contrôlées par `python outils/verifier-entetes.py`.

## Tester en local

```bash
python -m http.server 8080 --directory public
```

Puis ouvrir http://localhost:8080 et passer une commande d'essai jusqu'à la page de choix WhatsApp / Gmail.

Après une modification de `config.js`, `data.js`, `i18n.js`, `app.js` ou `styles.css` : augmenter le numéro `?v=` des cinq lignes `<link>` / `<script>` de `index.html` (par exemple `?v=20` devient `?v=21`). Les en-têtes obligent déjà les navigateurs à revérifier ces fichiers, mais un nouveau numéro garantit qu'aucun visiteur ne mélange ancienne et nouvelle version.

## Mise en ligne

N'importe quel hébergement de fichiers statiques convient : il suffit de servir `public/`, sans construction ni réécriture d'adresses. Une configuration prête existe pour chaque cas, et **[HEBERGEMENT.md](HEBERGEMENT.md)** donne les commandes pas à pas :

| Hébergement | Fichier |
|---|---|
| Netlify, Cloudflare Pages, Vercel | `netlify.toml`, `public/_headers`, `vercel.json` |
| Mutualisé Apache (OVH, o2switch, Hostinger, cPanel…) | `public/.htaccess` (envoyé avec le reste par FTP) |
| VPS + Caddy (HTTPS automatique) | `hebergement/caddy/Caddyfile` |
| VPS + Nginx | `hebergement/nginx/` |
| Docker | `Dockerfile` |

Après la mise en ligne : `python outils/verifier-entetes.py --url https://<domaine>`. Éviter GitHub Pages, où l'on ne peut pas poser les en-têtes de sécurité.

## Sécurité, en bref

CSP stricte sans script tiers, anti-iframe, HSTS, nosniff, Permissions-Policy, COOP et CORP ; aucun `innerHTML` avec des données ; panier revalidé contre le catalogue, aucun prix stocké ni affiché ; formulaire nettoyé et borné, téléphone marocain validé, champ piège anti-robots ; destinataires des commandes fixes et validés ; aucun cookie ni traceur. Détail et checklist de remise : [SECURITE.md](SECURITE.md).
