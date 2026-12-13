# Bilan du site — Coopérative Ait Tamnat

Date : 17/10/2026

## 1. Le site est prêt techniquement

- Boutique complète : catalogue par catégories, fiches produits avec variantes et photos, recherche, panier.
- 3 langues : français, anglais, espagnol.
- Commande en ligne : le client remplit le formulaire, puis envoie sa commande **depuis son propre WhatsApp ou son Gmail**, avec un message déjà rédigé et une référence unique (ex. `AT-261017-ABCD`).
- Aucun prix affiché : la coopérative appelle le client pour confirmer le prix total et la livraison.
- Pages : accueil, boutique, la coopérative, contact, livraison et retours, mentions légales, confidentialité, conditions de vente.
- Fonctionne sur téléphone, tablette et ordinateur.

## 2. Sécurité

Le site n'a ni serveur, ni base de données, ni mot de passe, ni script externe : il n'y a presque rien à pirater.

- Protection contre l'injection de code (en-têtes de sécurité + Trusted Types), contre l'affichage du site dans une page piégée, et HTTPS forcé.
- Formulaire contrôlé : nom, pays, téléphone international, ville et adresse vérifiés ; liens, e-mails et numéros interdits dans la remarque.
- Anti-robots : champ piège et délai de 15 secondes entre deux commandes.
- Numéro et e-mail cachés derrière « Voir le numéro » / « Voir l'e-mail », pour limiter les robots qui collectent les coordonnées.
- Détail complet : `SECURITE.md`.

## 3. À faire par la coopérative AVANT la mise en ligne

### a) Compléter les informations légales
Dans le fichier `public/assets/js/config.js`, bloc `legal`, remplir entre les guillemets :

| Champ | À mettre |
|---|---|
| `registration` | Numéro d'immatriculation au registre des coopératives |
| `ice` | Numéro ICE |
| `cndp` | Numéro de déclaration CNDP (loi 09-08 : le site recueille nom, téléphone et adresse) |
| `deliveryTime` | Délai de livraison, ex. « 2 à 5 jours ouvrés » |
| `host` | Nom et adresse de l'hébergeur (une fois le site en ligne) |
| `legalForm` | Forme exacte, ex. « Coopérative régie par la loi 112-12 » |

Tant qu'un champ est vide, le site affiche « À compléter ».

### b) Compléter les textes
- **Conditions de vente** : ajouter le droit de rétractation (loi 31-08, vente à distance) et ses exceptions (produits alimentaires ouverts…).
- **Confidentialité** : indiquer comment un client peut demander l'accès ou la suppression de ses données (WhatsApp ou e-mail).

### c) Protéger les comptes (10 minutes, le plus important)
1. **WhatsApp** → Paramètres → Compte → **Validation en deux étapes** → Activer, avec un PIN secret à 6 chiffres + un e-mail de récupération.
2. **Gmail** → myaccount.google.com → Sécurité → **Validation en deux étapes**.
3. Un mot de passe différent pour chaque compte.
4. **Ne jamais donner à personne un code reçu par SMS ou WhatsApp**, même à quelqu'un qui dit être un client ou le support.

## 4. Mise en ligne

- Le site publié est uniquement le dossier `public/`.
- Le plus simple et gratuit : **Netlify** (glisser le dossier `public/` sur app.netlify.com/drop) ou **Cloudflare Pages**. Pas à pas : `HEBERGEMENT.md`.
- Acheter un nom de domaine `.ma` (environ 150 à 250 MAD par an), **au nom de la coopérative**, avec renouvellement automatique.
- Créer les comptes (hébergeur, domaine) **au nom de la coopérative**, avec la validation en deux étapes.
- Après la mise en ligne : passer **une commande d'essai** sur WhatsApp et sur Gmail pour vérifier qu'elle arrive bien.

## 5. Au quotidien

- **Chaque commande est confirmée par téléphone** avant expédition. Pas de réponse après 2 appels : commande annulée.
- Sur WhatsApp, vérifier que le numéro de l'expéditeur correspond au numéro écrit dans la commande.
- Bloquer et signaler les numéros qui envoient de fausses commandes.
- Modifier un numéro, l'e-mail ou l'adresse : `public/assets/js/config.js`. Modifier les produits : `public/assets/js/data.js`. Mode d'emploi : `GUIDE.md`.

## 6. Contenu du dossier

| Élément | Rôle |
|---|---|
| `public/` | **Le site** (c'est ce dossier qu'on met en ligne) |
| `GUIDE.md` | Mode d'emploi : modifier coordonnées, produits, photos |
| `HEBERGEMENT.md` | Mettre le site en ligne, pas à pas |
| `SECURITE.md` | Rapport de sécurité détaillé |
| `BILAN.md` | Ce document |
| `hebergement/`, `Dockerfile`, `netlify.toml`, `vercel.json` | Réglages prêts pour chaque hébergeur |
| `outils/` | Vérification des en-têtes de sécurité |
