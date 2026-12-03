# Parcours 2 : récupérer une app pour la modifier en local

Une fois par app et par ordinateur. Prérequis : le parcours 1 fait sur ce Mac (`gh auth status` répond). Une app récupérée ici est une app que Vercel met déjà en ligne, ou au moins un dépôt GitHub qui existe.

## Pourquoi ça ne marche pas tout seul (à lui dire en trois phrases)

Le code vit à trois endroits : **GitHub** (la référence, avec l'historique), **son Mac** (l'atelier, adresse `localhost`) et **Vercel** (la vitrine en ligne). La version en ligne marche parce que Vercel a le code **et** les clés. Pour que la version locale marche, il faut trois choses sur le Mac : le **clone** (la copie du dépôt), les **dépendances** (les bibliothèques dont l'app a besoin, qui ne sont pas dans le dépôt) et les **clés** dans un fichier `.env.local`.

## 1. Choisir l'app et le dossier

- Liste ses dépôts : `gh repo list --limit 100`. Elle choisit. Le nom du dossier local sera le nom du dépôt (court, sans espace).
- Le dossier : `~/Apps/<app>`. `~/Apps` est dans son dossier personnel, en dehors de tout dossier synchronisé.
- **Jamais dans un dossier synchronisé** : iCloud Drive (y compris Bureau et Documents si l'option iCloud est active), Google Drive, Dropbox, OneDrive. La synchronisation abîme l'historique git et les dépendances, et peut envoyer des clés dans un nuage. Contrôle : `mkdir -p ~/Apps && cd ~/Apps && pwd -P` doit renvoyer `/Users/<son nom>/Apps`, et le chemin ne doit contenir ni `Mobile Documents`, ni `CloudStorage`, ni `Dropbox`, ni `OneDrive`, ni `Google Drive`.
- Si l'app existe déjà ailleurs sur le Mac (un ancien dossier, une copie téléchargée en zip) : dis-le, ne crée pas une deuxième copie sans son accord. Une copie sans dossier `.git` ne doit jamais servir à publier : la prochaine mise en ligne depuis GitHub écraserait ce travail.

## 2. Cloner

Cloner = télécharger une copie complète du dépôt, avec son historique, reliée au dépôt d'origine sur GitHub.

```
gh repo clone <pseudo>/<dépôt> ~/Apps/<app>
```

Si le dossier existe déjà et qu'il est un clone (`git -C ~/Apps/<app> remote -v` montre le bon dépôt) : récupère seulement les dernières modifications avec `git -C ~/Apps/<app> pull`.

Puis lis le mode d'emploi de l'app s'il existe (`AGENTS.md`, `CLAUDE.md` ou `README.md` à la racine) : il peut dire comment lancer, vérifier et publier cette app précise. Ce qu'il dit passe avant les commandes génériques de ce skill.

Dis-lui : à partir de maintenant, pour travailler sur cette app, elle ouvre **ce dossier** dans l'onglet Code (jamais `~/Apps` en entier), en mode Local (« Cet ordinateur »). Un dossier, une app, une séance.

Contrôle : `git -C ~/Apps/<app> status` répond « On branch main » (ou le nom de sa branche principale) sans erreur.

## 3. Installer les dépendances

Regarde le fichier de verrouillage à la racine (la liste exacte des versions) et utilise l'outil qui va avec :

| Fichier présent | Commande |
|---|---|
| `package-lock.json` | `npm ci` |
| `pnpm-lock.yaml` | `npx pnpm install --frozen-lockfile` |
| `yarn.lock` | `npx yarn install --frozen-lockfile` |
| aucun | `npm install` |
| `requirements.txt` (app Python) | `python3 -m venv .venv && .venv/bin/pip install -r requirements.txt` |

Si `package.json` demande une version de Node précise (rubrique `engines`, ou un fichier `.nvmrc`), compare avec `node --version` avant. Quelques minutes la première fois, c'est normal.

Contrôle : la commande se termine sans « ERR! » ; le dossier `node_modules` (ou `.venv`) existe.

## 4. Reconstituer `.env.local` sans jamais afficher une clé

`.env.local` est le fichier des clés de l'app sur le Mac (une ligne `NOM=valeur` par clé). Il n'est jamais sur GitHub, c'est voulu. Les clés existent chez Vercel, mais Vercel ne rend pas les valeurs sensibles : il faut les reconstituer depuis leur source.

Règle de lecture : tu n'affiches **que les noms** (`sed -E 's/=.*//' .env.local`), jamais une valeur. Pas de `cat`, `head`, `less`, ni de `grep` qui montre une ligne complète remplie.

1. **Quels noms l'app attend.** Lis `.env.example` (ou `.env.sample`) s'il existe : il ne contient que des noms. Sinon, cherche les noms dans le code : `grep -rhoE "process\.env\.[A-Z0-9_]+" src app lib pages 2>/dev/null | sort -u`. Montre-lui la liste des noms, en une phrase pour chacun (ce qu'il relie).
2. **Depuis Vercel d'abord** (ça réécrit le fichier en entier, donc toujours en premier) :

```
npx --yes vercel link --yes --project <nom du projet> --scope <son équipe>
npx --yes vercel env pull .env.local --yes
```

`npx --yes vercel link` relie le dossier à son projet Vercel (il crée un petit dossier `.vercel/`, ignoré par git). Son équipe et le nom du projet : `npx --yes vercel teams ls`, `npx --yes vercel project ls`, ou le connecteur Vercel. `npx --yes vercel env pull` prend les variables de l'environnement « Development » ; si des noms manquent parce qu'ils ne sont posés qu'en production, relance avec `--environment=production`.
3. **Repérer les valeurs vides ou factices.** Les variables marquées sensibles chez Vercel reviennent **vides**, ou avec le mot `sensitive` à la place de la clé : c'est normal, mais l'app refuse alors la connexion sans aucun message (vu chez Alexandre le 27/10 : 20 minutes perdues sur la clé `service_role`). Liste ces noms (cette commande ne montre aucune valeur) : `grep -E '^[A-Za-z_][A-Za-z0-9_]*=(""|"?sensitive"?)?$' .env.local | sed -E 's/=.*//'`. Tant que cette liste n'est pas vide, ne lance pas l'app : complète d'abord (étapes 4 à 6).
4. **Compléter depuis Supabase** (si l'app a une base ; si `npx --yes supabase login` a refusé, chaque commande prend le jeton devant, `SUPABASE_ACCESS_TOKEN="$(cat ~/.supabase-jeton)" npx --yes supabase ...`, parcours 1, étape 4) :
   - l'adresse du projet : `https://<ref>.supabase.co`, où `<ref>` est l'identifiant lu dans `npx --yes supabase projects list` (ce n'est pas un secret) ;
   - les clés : `npx --yes supabase projects api-keys --project-ref <ref> --reveal -o env > "$TMPDIR/sb-keys.env"` (`--reveal` donne les clés secrètes en entier, d'où la sortie redirigée vers un fichier temporaire hors du dépôt, jamais à l'écran). Pour savoir quels noms il contient, sans valeur : `sed -E 's/=.*//' "$TMPDIR/sb-keys.env"`. Puis recopie chaque valeur sous le nom que l'app attend, avec un petit script qui lit la valeur dans une variable et écrit la ligne dans `.env.local` sans l'afficher. Une variable qui contient `ANON` ou `PUBLISHABLE` attend la clé publique ; `SERVICE_ROLE` ou `SECRET`, la clé de service. Supabase peut proposer deux formats (anciennes clés `anon` et `service_role`, nouvelles clés `sb_publishable_` et `sb_secret_`) : suis le nom de la variable de l'app (`ANON` ou `SERVICE_ROLE` pour l'ancien format, `PUBLISHABLE` ou `SECRET` pour le nouveau). Supprime ensuite le fichier temporaire (`rm "$TMPDIR/sb-keys.env"`) ;
   - la clé de service donne tous les droits sur la base : elle ne va jamais dans un message, un commit ou un fichier synchronisé ;
   - le connecteur Supabase peut aussi donner l'adresse du projet et la clé publique.
5. **Ce qui ne se reconstitue pas** : le mot de passe de la base (`DATABASE_URL`, la chaîne de connexion complète, visible dans Supabase par le bouton « Connect »), et pour un cockpit la clé du coffre (`VAULT_KEY`, rangée dans son gestionnaire de mots de passe à la création). Ajoute la ligne `NOM=` vide dans `.env.local`, puis `open -e .env.local` : elle colle la valeur après le `=`, enregistre et ferme. Elle ne la colle jamais dans la conversation.
   - **Pour un cockpit, aucune clé d'outil ici** (Zernio, Stripe, Cal.com, Meta, Fathom, Tally…) : elles sont collées dans Réglages, Clés et jeton du cockpit (Connexions sur un cockpit d'avant le 2026-10-28) et rangées chiffrées dans sa base. Le cockpit local se branche sur la vraie base, il les lit là, rien à recopier. `.env.local` ne contient que les clés techniques (accès Supabase, `VAULT_KEY`, `CRON_SECRET`, secrets des webhooks). Si l'app réclame une clé d'outil en variable, c'est un ancien réglage : la clé se colle dans le cockpit, pas dans ce fichier.
6. **Un secret propre à l'app** (une valeur aléatoire, par exemple pour signer les sessions) qui n'existe que chez Vercel et revient vide : en local, tu peux en fabriquer un neuf sans l'afficher (`openssl rand -base64 32` écrit directement dans le fichier). Ne touche pas à celui de Vercel. **Jamais pour `VAULT_KEY`** : une clé neuve ne déchiffre pas les clés déjà rangées dans la base, il faut exactement celle de la production (étape 5).

**Le fichier doit être ignoré par git** (sinon il partirait sur GitHub au prochain envoi) :

```
git check-ignore -q .env.local && echo "ignoré : ok" || echo "PAS ignoré"
git ls-files | grep -iE '(^|/)\.env' || echo "aucun fichier de clés suivi : ok"
```

S'il n'est pas ignoré : ajoute `.env*` et `!.env.example` au fichier `.gitignore` (la liste des fichiers que git ne doit jamais envoyer) et revérifie. Si un fichier de clés est déjà suivi par git : stop, dis-le-lui, ces clés sont à refaire chez leur fournisseur (voir `depannage.md`).

Contrôle : la liste des noms vides est vide (ou ne contient que des variables optionnelles, que tu nommes) ; `.env.local` est ignoré.

## 5. Lancer en local et vérifier

1. Lis la rubrique `scripts` de `package.json` : le lancement est presque toujours `npm run dev`. Lance-le **en arrière-plan** (il tourne tant qu'on travaille) et lis sa sortie : elle donne l'adresse, par exemple `http://localhost:3000`. Si le port est pris, l'outil en choisit souvent un autre : prends celui qu'il affiche.
2. Vérifie toi-même que la page répond : `curl -s -o /dev/null -w "%{http_code}\n" http://localhost:<port>`. 200 est bon ; une redirection (307, 302) vers une page de connexion l'est aussi.
3. Ouvre-la pour elle : `open http://localhost:<port>`. Dis bien : « c'est l'adresse **locale**, pas l'adresse en ligne ».
4. Elle regarde et reconnaît son app. Si l'app a une connexion, elle se connecte avec son compte habituel : la version locale est branchée sur les vraies données, toute action y est réelle.

En cas d'échec, l'ordre de diagnostic : quel mode, quelle adresse, le dépôt est-il cloné dans le dossier ouvert, les dépendances installées, `.env.local` présent, puis le message d'erreur exact dans la sortie du serveur que tu as lancé.

Contrôle : code 200 (ou redirection) et elle confirme voir son app. Coche l'app dans le suivi avec son adresse locale.

## 6. Vercel relié au dépôt (à faire si un envoi sur GitHub ne met rien en ligne)

Sans ce lien, un `git push` arrive bien sur GitHub mais Vercel ne reconstruit rien. À vérifier une fois par projet Vercel, avant la première publication (parcours 3). Contrôle rapide : avec le connecteur Vercel, regarde si le projet indique un dépôt Git relié. Sinon, c'est elle qui clique, parce que l'autorisation se donne sur son compte GitHub :

1. Vercel, le projet, **Project Settings**, **Git**, le bouton pour connecter un dépôt Git, GitHub. Ou, de ton côté, depuis le dossier de l'app relié à Vercel : `npx --yes vercel git connect`.
2. La première fois, GitHub demande d'installer Vercel sur son compte : choisir son compte personnel, puis « All repositories » ou « Only select repositories » avec le dépôt coché, Save.
3. Le dépôt manque dans la liste : **« Configure GitHub App »**, puis sur GitHub « All repositories » ou « Only select repositories » avec le dépôt coché, Save, **recharger la page Vercel**, puis connecter. Si le dépôt appartient à une organisation GitHub et non à son compte personnel : sur le plan gratuit (Hobby), Vercel ne peut pas le déployer s'il est privé ; il faut le garder sur son compte personnel.
4. Vérifier que la branche de production est `main` (ou sa branche principale).
5. Si GitHub n'est proposé nulle part : dans les réglages de son compte Vercel (Account Settings, Authentication, Login Connections), GitHub doit figurer. S'il manque, elle le relie, puis reprend au point 1.

Contrôle : au prochain envoi (parcours 3), un nouveau déploiement apparaît dans l'onglet Deployments du projet en moins d'une minute.
