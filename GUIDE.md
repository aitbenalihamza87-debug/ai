# Guide du site Ait Tamnat

Ce guide a deux parties :

- **Partie 1 — pour le propriétaire** : aucune connaissance technique nécessaire.
- **Partie 2 — pour la personne qui vous aide** à mettre le site en ligne ou à le modifier.

---

# Partie 1 — Pour le propriétaire

## Ce que vous avez

- Une boutique en ligne en **français, anglais et espagnol**, avec tous vos produits et leurs photos.
- Le client choisit ses produits, remplit ses coordonnées, puis vous **envoie sa commande par WhatsApp ou par e-mail**. Le message arrive déjà rédigé : produits, contenance, quantité, nom, téléphone, adresse.
- **Vous rappelez le client** pour confirmer le prix et la livraison. Il n'y a pas de paiement en ligne.
- Le site ne coûte **rien chaque mois** : l'hébergement est gratuit. Seul le **nom de domaine** (l'adresse du site, par exemple `aittamnat.ma`) se paie chaque année, quelques centaines de dirhams au plus.

## Les informations à donner à la personne qui vous aide

Tant qu'elles ne sont pas remplies, le site affiche « À compléter par la coopérative ». **Sans numéro WhatsApp ni e-mail, aucune commande ne peut arriver.**

| Information | Exemple | Indispensable ? |
|---|---|---|
| Numéro WhatsApp qui reçoit les commandes | +212 6 00 00 00 00 | Oui (ou l'e-mail) |
| Adresse e-mail qui reçoit les commandes | cooperative.aittamnat@gmail.com | Oui (ou WhatsApp) |
| Téléphone affiché sur le site | +212 6 00 00 00 00 | Oui |
| Adresse de la coopérative | Douar …, commune …, province … | Oui |
| Nom officiel de la coopérative | Coopérative Ait Tamnat | Oui (loi) |
| Forme juridique | Coopérative régie par la loi 112-12 | Oui (loi) |
| Numéro d'immatriculation au registre des coopératives | … | Oui (loi) |
| ICE | … | Oui (loi) |
| Responsable de la publication du site | Nom et prénom | Oui (loi) |
| Numéro de déclaration CNDP | … | Oui (loi 09-08 sur les données personnelles) |
| Délai de livraison habituel | 2 à 5 jours ouvrés | Conseillé |
| Ce que vous acceptez en retour (rétractation) | 7 jours, sauf produits alimentaires ouverts | Conseillé |

La **déclaration CNDP** se fait sur le site de la CNDP (cndp.ma). Elle est nécessaire parce que le site recueille le nom, le téléphone et l'adresse des clients.

## « Être sur Google » : deux choses différentes

1. **Mettre le site en ligne** (l'héberger). Ce n'est pas Google qui héberge ce type de site. On utilise un service gratuit comme **Netlify**. La personne qui vous aide s'en occupe (partie 2).
2. **Être trouvé sur Google** : créer votre **fiche Google Business Profile**. Elle vous fait apparaître sur Google Maps et dans les recherches, avec vos horaires, vos photos et le lien vers le site. Elle est gratuite et très utile pour une coopérative. Ensuite, inscrire le site dans **Google Search Console**.

## Vos comptes : gardez-les à votre nom

Le site dépend de quelques comptes. **Ils doivent être à votre nom**, avec votre e-mail, même si quelqu'un d'autre vous aide :

- le compte de l'hébergeur (Netlify) ;
- le nom de domaine ;
- la fiche Google Business Profile ;
- la copie de sauvegarde du site (GitHub).

Trois règles simples :

1. Activez la **double vérification** (code reçu par SMS ou par une application) sur chacun de ces comptes.
2. Ne donnez **jamais un mot de passe par WhatsApp ou par e-mail**. Si quelqu'un doit intervenir, invitez-le sur le compte (il aura son propre accès), puis retirez-le quand il a fini.
3. Notez dans un endroit sûr où sont vos comptes et quand le nom de domaine doit être renouvelé (activez le renouvellement automatique).

---

# Partie 2 — Pour la personne qui aide

Site **statique** : du HTML, du CSS et du JavaScript, sans serveur, sans base de données, sans CMS, sans `npm`. Il suffit d'héberger le dossier tel quel.

## Les fichiers

| Fichier | Rôle | Modifier ? |
|---|---|---|
| `public/assets/js/config.js` | **Coordonnées** et **mentions légales** de la coopérative | Oui, c'est le premier fichier à remplir |
| `public/assets/js/data.js` | **Catégories** et **produits** (en français) | Oui |
| `public/assets/js/i18n.js` | Tous les **textes** du site en FR, EN, ES, et la traduction des produits | Oui, pour changer un texte |
| `public/assets/img/p/` | Photos des produits (format portrait 3:4, `.jpg`) | Oui |
| `public/assets/css/styles.css` | Apparence. Couleurs et polices en haut, dans `:root` | Avec précaution |
| `public/assets/js/app.js` | Fonctionnement : panier, commande, sécurité | Non, sauf développeur |
| `public/index.html` | Squelette de la page | Rarement |
| `public/_headers`, `vercel.json`, `netlify.toml` | En-têtes de sécurité et de cache (Netlify, Cloudflare, Vercel) | **Non** |
| `README.md`, `SECURITE.md`, `GUIDE.md` | Documentation | Oui |

## 1. Remplir les coordonnées

Dans `public/assets/js/config.js` (un seul bloc, `STORE`). Mettre les valeurs **entre guillemets** :

Les coordonnées actuelles (carte de visite du gérant) sont déjà remplies :

```js
email: ["81.amhabou", "gmail.com"].join("@"),   // l'adresse est coupée en deux autour du @ (voir ci-dessous)
whatsapp: "+212 6 53 64 16 29",                // numéro mobile marocain ; « 06 53 64 16 29 » marche aussi
phone: "+212 6 53 64 16 29",
address: "Douar Ighrem Nogdal, à 125 km de Marrakech et 75 km de Ouarzazate, Maroc",
instagram: "cooperative_argantamnat",         // sans le @ ; laisser "" pour ne pas l'afficher
```

**Pourquoi l'e-mail est coupé en deux** : des robots parcourent les sites pour récolter les adresses e-mail et y envoyer du spam. Écrite en deux morceaux, l'adresse n'est pas reconnue par ces robots, mais le site la reconstitue normalement. Pour la changer, modifier les deux morceaux : ce qui est avant le `@`, puis ce qui est après.

Puis le sous-bloc `legal` : dénomination, forme juridique, immatriculation, ICE, responsable de la publication, hébergeur, CNDP, délai de livraison. Pour l'hébergeur, recopier le nom et l'adresse publiés sur la page légale de l'hébergeur choisi (pour Netlify : netlify.com, page « Legal »).

Un numéro WhatsApp invalide ou une adresse e-mail mal écrite est **refusé** par le site : la carte correspondante reste « À compléter ». C'est voulu.

## 2. Tester sur l'ordinateur avant de publier

Dans le dossier du projet :

```bash
python -m http.server 8080 --directory public
```

Puis ouvrir http://localhost:8080. Passer une commande d'essai jusqu'au bout et vérifier que le message arrive bien sur WhatsApp et dans la boîte e-mail.

## 3. Mettre en ligne (gratuit)

**Le plus simple : Netlify, par glisser-déposer.**

1. Créer un compte sur netlify.com **avec l'e-mail du propriétaire**.
2. Aller sur app.netlify.com/drop et **glisser le dossier `public`** (et lui seul : les guides restent privés).
3. Le site est en ligne en HTTPS sur une adresse `quelque-chose.netlify.app`. Le fichier `public/_headers` est appliqué automatiquement (sécurité et cache).
4. Pour publier une modification : refaire un glisser-déposer du dossier `public` dans l'onglet *Deploys* du même site.

**Mieux à terme : relier le dépôt GitHub.** Dans Netlify, *Add new site → Import an existing project → GitHub*, choisir le dépôt `ait-tamnat-site`, sans commande de build ; le dossier `public` est indiqué par `netlify.toml`. Chaque `git push` met alors le site à jour tout seul.

Alternatives qui fonctionnent aussi : **Cloudflare Pages** (lit `_headers`) et **Vercel** (lit `vercel.json`).

**Autre hébergement** (offre mutualisée OVH, o2switch, Hostinger… ou serveur VPS) : tout est prévu. Le fichier **[HEBERGEMENT.md](HEBERGEMENT.md)** donne à la personne qui vous aide les étapes et les fichiers prêts pour chaque cas.

À éviter :
- **Google Sites** : ne peut pas héberger ce site.
- **GitHub Pages** : ne permet pas de poser les en-têtes de sécurité.
- **Firebase Hosting** (Google) : possible, mais il faudrait recopier tous les en-têtes dans un `firebase.json`.

## 4. Nom de domaine

1. Acheter le domaine **au nom de la coopérative**, avec le renouvellement automatique activé. Pour un `.ma`, passer par un bureau d'enregistrement agréé par l'ANRT ; pour un `.com`, par exemple OVH, Gandi ou Namecheap.
2. Netlify → *Domain management → Add a domain*, puis suivre les instructions DNS. Le certificat HTTPS est automatique.
3. Dans `public/index.html`, remplacer l'image de partage par son adresse complète : `<meta property="og:image" content="https://<domaine>/assets/img/p/00.jpg">`.

## 5. Apparaître sur Google

- **Google Business Profile** (business.google.com) : créer la fiche de la coopérative et y mettre le lien du site. C'est ce qui apporte le plus de visites pour un commerce local.
- **Google Search Console** (search.google.com/search-console) : ajouter le domaine (vérification par enregistrement DNS), puis demander l'indexation de la page d'accueil.
- À savoir : les pages du site utilisent des adresses en `#/` (`/#/boutique`, `/#/produit/amlou`). Google indexe surtout la **page d'accueil** ; les produits sont trouvés par les visiteurs une fois sur le site.

## 6. Modifications courantes

**Changer un texte** : chercher la phrase dans `public/assets/js/i18n.js` et la modifier **dans les trois langues** (`fr`, puis `en`, puis `es`). Ne pas toucher au nom avant les deux-points (`heroTitle:`), seulement au texte entre guillemets.

**Ajouter un produit** :
1. Mettre la photo dans `public/assets/img/p/` (portrait 3:4), par exemple `38.jpg`.
2. Dans `data.js`, copier un bloc produit existant et changer : `id` (unique, en minuscules, chiffres et tirets : `huile-nigelle`), `name`, `category` (une des catégories du haut du fichier), `tagline`, `description`, `usage`, `variants`.
3. Chaque variante s'écrit ainsi : `{ id: "100", label: "100 ml", image: img(38) }`. **Mettre la contenance dans `label`** : c'est elle qui apparaît dans la commande reçue (`"Rose · 100 ml"` si le produit a des parfums).
4. Dans `i18n.js`, ajouter la traduction du produit dans `CATALOG_TR.en.products` et `CATALOG_TR.es.products`, sinon le français s'affiche.

**Changer une photo** : ajouter la nouvelle photo **sous un nouveau nom** et changer le numéro dans `data.js`. Si on écrase l'ancienne photo, certains visiteurs verront l'ancienne pendant 24 heures.

**Après chaque modification** :
1. Dans `public/index.html`, augmenter le numéro `?v=` des cinq lignes qui le contiennent (par exemple `?v=20` devient `?v=21`) : ainsi, aucun visiteur ne garde l'ancienne version en mémoire.
2. Tester (étape 2), puis publier (étape 3).

## 7. Ce qu'il ne faut pas faire

- **Ne pas supprimer ni modifier `public/_headers`, `vercel.json` et `netlify.toml`** : ils protègent le site (voir `SECURITE.md`).
- **Ne pas ajouter de script externe** (Google Analytics, Meta Pixel, chat, widget) sans développeur. La sécurité du site les bloque volontairement. Les ajouter demande de modifier cette sécurité **et** d'afficher une bannière de consentement aux cookies (obligation légale).
- **Ne pas mettre de mot de passe ni de clé** dans les fichiers du site : tout ce qui est dans le dossier est public.
- **Ne pas inventer** les informations légales : les laisser « à compléter » plutôt que mettre une valeur fausse.

## 8. Sauvegarde

Le site est sauvegardé dans un dépôt GitHub **privé** : `ait-tamnat-site`. Pour le donner au propriétaire, deux possibilités :
- GitHub → *Settings → Transfer ownership* vers son compte ;
- ou *Settings → Collaborators* pour l'inviter.

Après une modification : `git add -A`, `git commit -m "…"`, `git push`.

## 9. Avant de dire « c'est fini »

Reprendre la **checklist de remise** à la fin de `SECURITE.md` et cocher chaque ligne.
