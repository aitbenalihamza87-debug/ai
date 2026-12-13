# Héberger le site

Le site est **100 % statique** : il suffit de servir le dossier `public/` comme des fichiers ordinaires.

- **Pas d'étape de construction** (ni `npm`, ni compilation) : ce qui est dans `public/` est ce qui est publié.
- **Pas de règle de réécriture** : les pages utilisent des adresses en `#/…` (`/#/boutique`), donc le serveur ne reçoit jamais que `/`, `/index.html` et les fichiers de `assets/`.
- **HTTPS obligatoire** : le site force HTTPS et envoie l'en-tête HSTS.
- **En-têtes de sécurité** : `public/_headers` fait référence. Chaque type d'hébergement a sa configuration prête dans ce dépôt, avec exactement les mêmes valeurs.

## Choisir

| Hébergement | Pour qui | Configuration fournie | Section |
|---|---|---|---|
| Netlify, Cloudflare Pages, Vercel | Le plus simple, gratuit, HTTPS automatique | `netlify.toml`, `public/_headers`, `vercel.json` | [1](#1-plateforme-netlify-cloudflare-pages-vercel) |
| Hébergement mutualisé Apache (OVH, o2switch, Hostinger, Ionos, cPanel…) | Une offre classique avec FTP | `public/.htaccess` | [2](#2-hébergement-mutualisé-apache) |
| VPS avec **Caddy** | Un serveur à soi, configuration la plus courte, HTTPS automatique | `hebergement/caddy/Caddyfile` | [3](#3-vps--caddy-recommandé-sur-vps) |
| VPS avec **Nginx** | Un serveur où Nginx est déjà utilisé | `hebergement/nginx/` | [4](#4-vps--nginx) |
| **Docker** | Un serveur ou une plateforme qui fait tourner des conteneurs | `Dockerfile` | [5](#5-docker) |
| Autre serveur (IIS, Express, Traefik…) | | Liste des en-têtes à reproduire | [6](#6-autre-serveur) |

Dans les fichiers de configuration, **remplacer `exemple.ma`** par le vrai domaine.

---

## 1. Plateforme (Netlify, Cloudflare Pages, Vercel)

**Netlify**
- Sans compte Git : glisser le dossier `public/` sur https://app.netlify.com/drop.
- Avec le dépôt Git : *Add new site → Import an existing project*, sans commande de construction. `netlify.toml` indique déjà le dossier `public`, et les en-têtes viennent de `public/_headers`.

**Cloudflare Pages**
- *Create a project → Connect to Git*, *Build command* vide, *Build output directory* : `public`.
- Les en-têtes viennent de `public/_headers`.

**Vercel**
- *Add New → Project*, importer le dépôt, *Framework Preset* : **Other**.
- `vercel.json` indique `public` et pose les en-têtes.

Le domaine se branche dans les réglages de la plateforme (voir [Domaine](#domaine-dns)).

---

## 2. Hébergement mutualisé Apache

1. Dans le panneau de l'hébergeur, **activer le certificat SSL gratuit** (Let's Encrypt) pour le domaine.
2. Avec un client FTP (FileZilla…), envoyer **le contenu** de `public/` dans le dossier web du domaine (`www/`, `public_html/` ou `htdocs/`, selon l'hébergeur). `index.html` doit se trouver directement dans ce dossier.
3. **Ne pas oublier `.htaccess`** : c'est un fichier caché. Dans FileZilla, menu *Serveur → Forcer l'affichage des fichiers cachés*. C'est lui qui force HTTPS et pose les en-têtes de sécurité et de cache.
4. Vérifier (voir [Vérifier](#vérifier)).

Si l'hébergeur renvoie une **erreur 500** après l'envoi de `.htaccess`, c'est que `mod_headers` n'est pas activé : demander au support de l'activer. Il l'est chez tous les grands hébergeurs.

---

## 3. VPS + Caddy (recommandé sur VPS)

Caddy obtient et renouvelle le certificat HTTPS tout seul. Exemple pour Debian 12 ou Ubuntu 24.04, sur un serveur où le domaine pointe déjà vers l'IP du VPS (voir [Domaine](#domaine-dns)).

```bash
# 1. Installer Caddy (paquet officiel de la distribution)
sudo apt update && sudo apt install -y caddy rsync

# 2. Copier le site (depuis le dossier du projet, sur votre machine ; scp marche aussi)
rsync -av --delete public/ utilisateur@IP_DU_VPS:/tmp/ait-tamnat/
# puis sur le VPS :
sudo mkdir -p /var/www/ait-tamnat/public
sudo rsync -a --delete /tmp/ait-tamnat/ /var/www/ait-tamnat/public/

# 3. Configuration : copier hebergement/caddy/Caddyfile sur le VPS, remplacer exemple.ma, puis
sudo cp Caddyfile /etc/caddy/Caddyfile
sudo caddy validate --config /etc/caddy/Caddyfile
sudo systemctl reload caddy
```

Les ports 80 et 443 doivent être ouverts (pare-feu du VPS et de l'hébergeur). Sur une distribution plus ancienne, installer Caddy depuis le dépôt officiel : https://caddyserver.com/docs/install.

---

## 4. VPS + Nginx

Trois fichiers dans `hebergement/nginx/` :
- `securite.conf` : les en-têtes de sécurité, inclus partout ;
- `premier-certificat.conf` : sert une seule fois, pour obtenir le certificat ;
- `site.conf` : la configuration définitive.

```bash
# 1. Installer
sudo apt update && sudo apt install -y nginx certbot rsync

# 2. Copier le site (comme pour Caddy, étape 2) dans /var/www/ait-tamnat/public

# 3. En-têtes de sécurité
sudo cp hebergement/nginx/securite.conf /etc/nginx/snippets/ait-tamnat-securite.conf

# 4. Premier certificat : site en HTTP le temps de la vérification (remplacer exemple.ma dans le fichier)
sudo cp hebergement/nginx/premier-certificat.conf /etc/nginx/sites-available/ait-tamnat
sudo ln -s /etc/nginx/sites-available/ait-tamnat /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx
sudo certbot certonly --webroot -w /var/www/ait-tamnat/public -d exemple.ma -d www.exemple.ma \
     --deploy-hook "systemctl reload nginx"

# 5. Configuration définitive (remplacer exemple.ma dans le fichier)
sudo cp hebergement/nginx/site.conf /etc/nginx/sites-available/ait-tamnat
sudo nginx -t && sudo systemctl reload nginx
```

Le renouvellement du certificat est automatique : `certbot` installe une tâche planifiée, et `site.conf` laisse passer ses vérifications. Pour tester : `sudo certbot renew --dry-run`.

À savoir : dans Nginx, un bloc `location` qui déclare un `add_header` **n'hérite plus** de ceux du bloc parent. C'est pourquoi `securite.conf` est inclus dans chaque `location` de `site.conf`. Conserver ce principe si vous ajoutez un bloc.

---

## 5. Docker

```bash
docker build -t ait-tamnat .
docker run -d --name ait-tamnat --restart unless-stopped -p 8080:8080 ait-tamnat
```

Le conteneur (Nginx, configuration `hebergement/docker/nginx.conf`) sert le site en **HTTP sur le port 8080**, avec tous les en-têtes de sécurité et de cache. Le HTTPS se fait devant lui, par le proxy déjà en place sur le serveur. Exemple avec Caddy :

```
exemple.ma {
	reverse_proxy localhost:8080
}
```

Pour mettre à jour : `docker build` à nouveau, puis `docker rm -f ait-tamnat` et `docker run` comme ci-dessus.

---

## 6. Autre serveur

N'importe quel serveur de fichiers statiques convient. Il doit :

1. servir le dossier `public/` (avec `index.html` comme page d'accueil) ;
2. forcer HTTPS ;
3. envoyer sur toutes les réponses les en-têtes du bloc `/*` de `public/_headers` : `Content-Security-Policy`, `Strict-Transport-Security`, `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `Permissions-Policy`, `Cross-Origin-Opener-Policy`, `Cross-Origin-Resource-Policy` ;
4. envoyer `Cache-Control` selon le dossier : `assets/js` et `assets/css` → `public, max-age=0, must-revalidate`, `assets/img` → `public, max-age=86400`, `assets/fonts` → `public, max-age=31536000, immutable` ;
5. servir `.woff2` en `font/woff2` et `.webp` en `image/webp`.

Copier les valeurs **exactes** depuis `public/_headers`, puis vérifier avec le script (voir ci-dessous).

---

## Domaine (DNS)

Chez le bureau d'enregistrement du domaine :

| Hébergement | Enregistrement |
|---|---|
| VPS (Caddy, Nginx, Docker) | `A` : `exemple.ma` → IP du VPS, et `A` (ou `CNAME`) : `www` → même IP |
| Mutualisé | indiqué par l'hébergeur (souvent automatique si le domaine est chez lui) |
| Netlify, Cloudflare Pages, Vercel | indiqué par la plateforme dans ses réglages de domaine (`CNAME` ou `A`) |

La propagation prend de quelques minutes à quelques heures. Le certificat HTTPS ne peut être obtenu qu'**après**.

Après avoir branché le domaine, mettre l'adresse complète de l'image de partage dans `public/index.html` : `<meta property="og:image" content="https://exemple.ma/assets/img/p/00.jpg">`.

---

## Vérifier

```bash
python outils/verifier-entetes.py --url https://exemple.ma
```

Le script (Python 3, aucune installation) vérifie que la page finale est en HTTPS, que les 8 en-têtes de sécurité sont présents avec les bonnes valeurs, et que les règles de cache sont appliquées aux scripts, aux styles, aux images et aux polices. Il termine par « Tout est conforme » ou par la liste des écarts.

Sans Python : `curl -I https://exemple.ma` affiche les en-têtes, ou l'outil en ligne https://securityheaders.com.

Puis, sur le site en ligne : passer une commande d'essai jusqu'au bout et vérifier qu'elle arrive bien sur WhatsApp et dans la boîte e-mail.

## Mettre à jour le site

1. Modifier les fichiers (voir le tableau « Je veux changer… » du [README](README.md)).
2. Augmenter le numéro `?v=` des cinq lignes de `public/index.html` qui le contiennent.
3. Republier `public/` par le même chemin qu'à l'installation : glisser-déposer, FTP, `rsync`, `git push` ou `docker build`.

## Modifier un en-tête de sécurité

1. Modifier d'abord `public/_headers`, qui fait référence.
2. Reporter la même valeur dans `vercel.json`, `public/.htaccess`, `hebergement/nginx/securite.conf`, `hebergement/caddy/Caddyfile` et, pour la CSP, dans la balise `<meta>` de `public/index.html` (sans `frame-ancestors`).
3. Lancer `python outils/verifier-entetes.py` : il signale tout fichier oublié.
