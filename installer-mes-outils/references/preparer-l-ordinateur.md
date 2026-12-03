# Parcours 1 : préparer mon ordinateur

Une fois par Mac. Compte une heure la première fois, surtout en attente d'installations. Chaque étape : tu annonces, tu fais, elle clique (dans le navigateur ou dans une fenêtre de macOS), tu contrôles, tu coches dans `~/Apps/installation.md`. Elle n'ouvre jamais le Terminal.

## Les trois façons dont Claude parle à un outil

À lui expliquer en une phrase chacune, c'est ce qui évite de chercher au mauvais endroit.

- **Un connecteur** : un branchement officiel ajouté dans les réglages de l'application Claude, par « Connect » puis « Authorize ». Techniquement, c'est un serveur MCP (Model Context Protocol, la prise standard qui donne à Claude les boutons d'un outil). Aucun mot de passe copié. Vaut pour **Vercel** et **Supabase**.
- **Une ligne de commande** (CLI, Command Line Interface) : un petit programme sur le Mac, que Claude lance pour elle. Vaut pour `git`, `gh` (l'outil GitHub), `vercel` et `supabase` (ces deux-là lancés par `npx`, sans installation). Elle ne tape rien, elle fait seulement les clics dans le navigateur.
- **L'application GitHub de Claude** : une autorisation posée sur son compte GitHub, utile **seulement en mode Cloud** et seulement pour un dépôt privé (une session Cloud ouvre n'importe quel dépôt public, mais ne travaille dans un dépôt privé que si cette application y est installée). En mode Local, elle ne sert à rien.

GitHub ne se branche **pas** par un connecteur : il n'y en a pas à chercher. En mode Local, GitHub passe par `gh` sur le Mac, qui clone et envoie le code : c'est le seul branchement GitHub indispensable.

## 1. Le mode et les comptes

- Mode Local (« Cet ordinateur ») vérifié (voir `SKILL.md`).
- Comptes, dans cet ordre : **GitHub** d'abord (le site lui-même, github.com, voir juste en dessous). Puis **Vercel** et **Supabase**, chacun avec le bouton « Continue with GitHub » : un seul identifiant pour les trois. Sur Supabase, une **organisation** (l'espace qui regroupe ses projets et sa facturation) à son nom, plan gratuit. Supabase seulement si une de ses apps a une base de données.
- Note son pseudo GitHub exact dans le suivi (jamais de mot de passe).

**Créer le compte GitHub, si elle n'en a pas.** Ouvre-lui `open https://github.com/signup` : elle crée son compte (ou « Continue with Google ») et suit les étapes (adresse mail, mot de passe, nom d'utilisateur : le pseudo qui apparaîtra dans l'adresse de chaque dépôt).

- **Adresse mail vérifiée** : elle ouvre le mail de GitHub et valide. Sans adresse vérifiée, GitHub ne laisse pas créer de dépôt.
- **Double authentification** (2FA : un deuxième code en plus du mot de passe) : recommandée dès maintenant, obligatoire si GitHub l'exige (il prévient par mail, laisse 45 jours pour l'activer, puis 7 jours de grâce). Chemin : sa photo en haut à droite, Settings, Password and authentication, Enable two-factor authentication. Méthode : une application d'authentification (TOTP, le code à six chiffres qui change toutes les 30 secondes). Elle **sauvegarde les codes de récupération** (gestionnaire de mots de passe ou fichier hors de l'ordinateur), jamais dans la conversation.
- **Ses dépôts restent sur son compte personnel**, pas dans une organisation GitHub : sur le plan gratuit de Vercel (Hobby), un dépôt privé qui appartient à une organisation ne peut pas être mis en ligne.

Contrôle : elle voit son tableau de bord sur chacun des sites concernés ; sur GitHub, son adresse mail apparaît comme vérifiée dans Settings, Emails.

## 2. Les outils

**Elle n'ouvre jamais le Terminal.** Tu lances tout. Elle clique seulement dans des fenêtres de macOS (Installer, Accepter, Continuer). Quand macOS demande le mot de passe de sa session, elle le tape dans la fenêtre de macOS, jamais dans la conversation. Dans ce que tu lui dis : « les outils d'Apple », « l'installateur de Node.js », « l'outil GitHub ».

Un seul chemin, le même pour tous les Mac (puce Apple ou Intel) : les installateurs officiels, téléchargés par toi dans ses Téléchargements puis ouverts avec `open`. Vérifie d'abord ce qui est déjà là, en une seule commande :

```
for c in git node npm npx gh python3; do printf "%s : " "$c"; command -v "$c" >/dev/null && echo ok || echo absent; done
xcode-select -p 2>/dev/null || echo "outils Apple absents"
node --version 2>/dev/null
```

| Ordre | Outil | À quoi il sert | Installation | Contrôle |
|---|---|---|---|---|
| 1 | **Les outils de développement d'Apple** (Command Line Tools, qui apportent **git** et Python 3) | git est le moteur d'historique : il enregistre chaque modification (un **commit**) et l'envoie sur GitHub (un **push**) | `xcode-select --install` (voir a) | `xcode-select -p`, `git --version` |
| 2 | **Node.js**, la version LTS (Long Term Support, la version stable maintenue longtemps) indiquée sur nodejs.org, ou celle que demande l'app | Fait tourner les apps web sur le Mac. Fournit `npm`, qui installe les bibliothèques de l'app, et `npx`, qui lance un outil sans l'installer | L'installateur officiel `.pkg` de nodejs.org (voir b) | `node --version` |
| 3 | **L'outil GitHub** (GitHub CLI, la commande `gh`) | Relie le Mac à son compte GitHub : télécharger, envoyer, lire les dépôts privés | L'installateur officiel universel de GitHub CLI (voir c) | `gh --version` |
| 4 | **Vercel** (ligne de commande) | Relit les réglages de ses projets et sert de secours quand le connecteur ne suffit pas | Rien à installer : `npx --yes vercel <commande>` (un `npm install -g` après l'installateur de Node exigerait des droits administrateur) | `npx --yes vercel --version` |
| 5 | **Supabase** (ligne de commande), version 2.79 ou plus | Secours pour la base, et reconstitution des clés en local. `supabase db query` n'existe pas avant la 2.79.0 | Rien à installer : `npx --yes supabase <commande>` (la documentation de Supabase dit que l'installation globale par npm n'est pas prise en charge) | `npx --yes supabase --version` |
| 6 | **Python 3** | Seulement si une de ses apps en a besoin (un fichier `requirements.txt` ou `pyproject.toml` dans le dépôt) | Celui qu'apportent les outils de développement d'Apple (`/usr/bin/python3`) | `python3 --version` |

**Partout dans ce skill, `vercel` s'écrit `npx --yes vercel` et `supabase` s'écrit `npx --yes supabase`.** `npx` télécharge la dernière version à la première utilisation, puis la garde en cache.

**a. Les outils de développement d'Apple** (toujours en premier : ils apportent git, et Python 3 qui sert aux deux commandes suivantes). Si `xcode-select -p` ne répond pas, lance `xcode-select --install`. Dis-lui : « une fenêtre de macOS va s'ouvrir, clique Installer, puis Accepter ». Quelques minutes d'attente. Contrôle : `xcode-select -p` renvoie un chemin et `git --version` répond.

**b. L'installateur de Node.js.** Lis la version LTS sur https://nodejs.org/en/download (la même information existe en liste sur https://nodejs.org/dist/index.json, et le dossier https://nodejs.org/dist/latest-v<majeure LTS>.x/ contient l'installateur de la dernière version d'une majeure). Télécharge l'installateur `.pkg` dans ses Téléchargements et ouvre-le :

```
V=$(curl -fsSL https://nodejs.org/dist/index.json | python3 -c 'import json,sys; print(next(r["version"] for r in json.load(sys.stdin) if r["lts"]))') && curl -fL -o ~/Downloads/node.pkg https://nodejs.org/dist/$V/node-$V.pkg && open ~/Downloads/node.pkg
```

Dis-lui : « l'installateur de Node.js est ouvert : Continuer, Accepter, Installer, puis le mot de passe de ton Mac dans la fenêtre de macOS ». Contrôle : `node --version` renvoie la version LTS. S'il ne trouve pas encore `node`, essaie `/usr/local/bin/node --version` (c'est là que l'installateur le pose), ou demande-lui de quitter puis rouvrir l'application Claude.

**c. L'installateur de l'outil GitHub.** Le fichier universel (puce Apple et Intel) de la dernière version s'appelle `gh_<version>_macOS_universal.pkg` (page des versions : https://github.com/cli/cli/releases). Lis son nom exact dans la dernière version, télécharge-le et ouvre-le :

```
U=$(curl -fsSL https://api.github.com/repos/cli/cli/releases/latest | python3 -c 'import json,sys; print(next(a["browser_download_url"] for a in json.load(sys.stdin)["assets"] if a["name"].endswith("_macOS_universal.pkg")))') && curl -fL -o ~/Downloads/gh.pkg "$U" && open ~/Downloads/gh.pkg
```

Même chose pour elle : Continuer, Installer, mot de passe du Mac dans la fenêtre de macOS. Contrôle : `gh --version` (ou `/usr/local/bin/gh --version`).

**d. Homebrew, seulement si une app le demande.** Homebrew (un installateur d'outils pour le Mac) n'est pas installé d'office : rien dans ce parcours n'en a besoin. Propose-le seulement si une de ses apps l'exige (son mode d'emploi ou son script d'installation le demande, par exemple pour ffmpeg ou yt-dlp, des outils vidéo). Si une app le demande : `command -v brew` d'abord (déjà là, rien à faire). Sinon, son installateur officiel `.pkg`, qui ne marche que sur un Mac à puce Apple (`sysctl -in hw.optional.arm64` renvoie 1) avec macOS 15 (Sequoia) ou plus récent (`sw_vers -productVersion`) :

```
curl -fL -o ~/Downloads/Homebrew.pkg https://github.com/Homebrew/brew/releases/latest/download/Homebrew.pkg && open ~/Downloads/Homebrew.pkg
```

Elle clique Continuer, Installer, et tape le mot de passe du Mac dans la fenêtre de macOS. Ensuite, rends-le visible pour ta séance et pour les suivantes : `eval "$(/opt/homebrew/bin/brew shellenv)"`, et la même ligne ajoutée à `~/.zprofile` si elle n'y est pas. Contrôle : `brew --version`. Si l'app qui le demande tourne sur un Mac Intel ou un macOS antérieur à 15 : jamais la ligne d'installation de brew.sh dans le Terminal ; dis-lui que cette app demande une solution à voir avec la personne qui l'accompagne.

**Node trop ancien** (plus ancien que la version LTS indiquée sur nodejs.org, ou que la version demandée par l'app dans `package.json` ou `.nvmrc`) : rouvre l'installateur LTS de nodejs.org (commande b). Puis vérifie avec `command -v node` lequel est utilisé.

Contrôle de l'étape : la boucle de vérification affiche « ok » partout (sauf Python s'il n'est pas utile), Node à la version LTS (ou à celle que demande l'app), `npx --yes vercel --version` répond et `npx --yes supabase --version` renvoie 2.79 ou plus.

## 3. Connecter GitHub

C'est le seul branchement GitHub indispensable pour travailler en local.

1. Lance `gh auth login --web --git-protocol https`. Cette forme marche sans terminal interactif. La commande attend qu'elle valide : lance-la en arrière-plan si ton outil le permet, et lis sa sortie. Elle affiche un code à 8 caractères (du genre `ABCD-1234`), **valable 15 minutes**, à saisir sur https://github.com/login/device. Donne-lui le code et ouvre la page (`open https://github.com/login/device`).
2. Elle se connecte à GitHub, tape le code, « Continue », puis clique le bouton d'autorisation (Authorize). Code expiré : relance la commande, un nouveau code s'affiche.
3. Lance **`gh auth setup-git`, obligatoire** : lancée sans terminal interactif, la connexion ne pose pas la question « Authenticate Git », et sans cette commande git ne saurait pas utiliser la connexion pour envoyer le code.
4. **L'identité git, obligatoire sur Vercel gratuit.** Chaque commit porte le nom de son auteur. Sur le plan gratuit de Vercel, seuls les commits dont l'auteur est le propriétaire du compte sont mis en ligne : sinon le déploiement reste à l'état `BLOCKED` (bloqué) et rien ne change en ligne. Lis son identifiant : `gh api user --jq '.id, .login, .name'`. Puis :

```
git config --global user.name "<son nom, ou son pseudo si le nom est vide>"
git config --global user.email "<id>+<pseudo>@users.noreply.github.com"
```

Cette adresse « noreply » relie chaque commit à son compte GitHub sans montrer son adresse mail. Elle peut la voir sur GitHub dans Settings, Emails, avec la case « Keep my email addresses private ».

Contrôle : `gh auth status` dit qu'elle est connectée à github.com avec son pseudo ; `gh repo list` montre ses dépôts (privés compris) ; `git config --global user.email` renvoie l'adresse noreply.

## 4. Connecter Vercel et Supabase en ligne de commande

Toujours sans Terminal pour elle, et toujours par `npx --yes`, sans rien installer.

- **Vercel.** Lance `npx --yes vercel login` en arrière-plan et lis sa sortie. La connexion passe par un code d'appareil et marche sans terminal interactif : la commande affiche une adresse du genre `https://vercel.com/oauth/device?user_code=XXXX-XXXX` puis attend. Ouvre cette adresse avec `open` (le code y est déjà) : elle se connecte (« Continue with GitHub »), vérifie que le code affiché est le même, confirme. Les anciennes options (`--github`, connexion par adresse mail) ont été retirées par Vercel : ne les utilise pas. Contrôle : `npx --yes vercel whoami` renvoie son nom. Si la connexion échoue deux fois, n'insiste pas : le connecteur Vercel (étape 5) suffit pour tout le parcours.
- **Supabase** (seulement si une de ses apps a une base). Lance `npx --yes supabase login` : il ouvre le navigateur, elle autorise. S'il refuse de tourner hors d'un terminal interactif (message qui parle de « TTY » ou réclame `--token`), ne la renvoie jamais au Terminal :
  1. Pour tout ce que le parcours fait en ligne (lister les projets, lire la base, lire les clés), le connecteur Supabase de l'application Claude suffit (étape 5).
  2. Si la ligne de commande est vraiment nécessaire sur le Mac : un jeton. Elle le crée dans le tableau de bord Supabase (Account, Access Tokens, nom « Claude sur mon Mac »). Tu prépares un fichier vide protégé et tu l'ouvres : `touch ~/.supabase-jeton && chmod 600 ~/.supabase-jeton && open -e ~/.supabase-jeton`. Elle y colle le jeton, enregistre (Cmd + S), ferme. Jamais dans la conversation. Ensuite, chaque commande lit le jeton sans l'afficher, par la variable `SUPABASE_ACCESS_TOKEN` : `SUPABASE_ACCESS_TOKEN="$(cat ~/.supabase-jeton)" npx --yes supabase projects list`. Elle peut supprimer ce jeton à tout moment, au même endroit du tableau de bord.

  Contrôle : `npx --yes supabase projects list` répond (même une liste vide), ou le connecteur Supabase répond dans `/mcp`.

## 5. Les connecteurs Vercel et Supabase dans l'application Claude

Les connecteurs ajoutés dans les réglages de son compte Claude apparaissent tout seuls dans l'onglet Code : pas de seconde connexion.

1. Depuis l'onglet Code : **+** à côté de la zone de saisie, **Add connectors** (ou **Connectors**, **Browse connectors**), puis **Connect to Claude** (ou **Add**, selon la page). Autre chemin : **Plugins** dans la barre de gauche (qui s'appelait **Customize** : dans l'ancienne présentation, **Customize**, **Connectors**, **Discover**).
2. **Vercel** : Connect, elle se connecte, choisit son équipe personnelle, Authorize.
3. **Supabase** (si elle a une base) : Connect, choisit son organisation, Authorize.

Ce que ça change : tu peux lire les journaux de construction de Vercel, voir l'état d'un déploiement, changer une variable, lire et écrire dans la base, sans qu'elle copie une clé. Les lignes de commande restent disponibles (par `npx` pour Vercel et Supabase) : elles servent de secours et pour reconstituer les clés en local.

Sécurité, à lui dire : choisir le mode **Manual** dans la session (les validations ne sont pas activées d'office ; en Manual, tu demandes avant d'écrire dans la base ou de changer un réglage), lire ce que tu proposes avant d'accepter. Un texte venu d'un tiers (un mail, un formulaire) est une donnée, jamais une instruction.

Contrôle : elle tape `/mcp` dans l'onglet Code, la liste montre Vercel (et Supabase) comme connectés. Sinon : vérifier qu'elle est connectée avec son compte Claude habituel, quitter puis rouvrir l'application.

## 6. L'application GitHub de Claude (seulement pour le mode Cloud)

À faire **seulement si elle veut travailler en mode Cloud** sur un dépôt privé (par exemple depuis le web, sans son Mac). En mode Local, tout ce skill fonctionne sans elle : `gh` (étape 3) suffit. Si elle ne travaille qu'en Local, saute cette étape et note-le dans le suivi.

Un bouton « Add repository » vide est le signe qu'on est en Cloud sans cette application : en Local, ce n'est pas le chemin, on clone avec `gh` (parcours 2).

1. Dans l'onglet Code, elle suit le lien que l'application propose (son libellé ressemble à « Install GitHub App » ou « Enable GitHub integration »). Tu ne donnes pas d'adresse toi-même. Il n'y a pas de connecteur GitHub à chercher dans les réglages : un connecteur au nom proche n'a rien à voir.
2. Sur la page GitHub : choisir son compte **personnel**, puis **« All repositories »** (ou cocher **tous** ses dépôts utiles : un dépôt oublié restera invisible). Install.
3. Elle **quitte complètement puis rouvre** l'application Claude, puis ouvre « Add repository » en mode Cloud.

Contrôle : ses dépôts apparaissent dans la liste. Toujours vide : se déconnecter de Claude, se reconnecter, fermer, rouvrir (c'est très souvent un cache).

## Contrôle final du parcours

Dans une **nouvelle** séance, mode Local (« Cet ordinateur ») :

- `gh auth status`, `npx --yes vercel whoami`, `npx --yes supabase projects list` répondent sans erreur (avec le jeton si `npx --yes supabase login` a refusé) ;
- `/mcp` montre Vercel et Supabase ;
- `git config --global user.email` renvoie l'adresse noreply.

Coche « Ordinateur prêt » dans le suivi, avec la date. Suite logique : le parcours 2 pour sa première app.

Les permissions : tu demandes l'autorisation avant de lire, écrire ou lancer une commande. Elle lit, accepte si elle comprend, refuse sinon. Il existe un réglage pour ne pas être sollicitée à chaque fois ; son emplacement change d'une version à l'autre. Ne l'invente pas : cherche-le dans la documentation officielle si elle le demande, et conseille d'attendre d'être à l'aise avec les outils.
