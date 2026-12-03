---
name: installer-mes-outils
description: "Prépare un Mac pour modifier ses applications avec Claude sans savoir coder : installe et connecte les outils (les outils de développement d'Apple avec git, Node, l'outil GitHub, Vercel et Supabase sans installation), branche Claude à GitHub, Vercel et Supabase, récupère une app sur l'ordinateur pour la modifier en local, puis apprend la boucle modifier, vérifier, publier, revenir en arrière. Claude tape toutes les commandes, la personne fait seulement les clics dans le navigateur et dans les fenêtres d'installation de macOS, sans jamais ouvrir le Terminal. Inclut un tableau de dépannage. Utiliser quand la personne dit \"installe mes outils\", \"prépare mon ordinateur\", \"connecte GitHub à Claude\", \"je ne vois pas mon dépôt\", \"Add repository est vide\", \"le localhost ne s'ouvre pas\", \"récupère mon app\", \"mets mon app en local\", \"je veux modifier mon app\", \"comment publier\", \"publie\", \"mon site ne se met pas à jour\", \"Vercel bloque\", \"reviens en arrière\", ou tape /installer-mes-outils."
---

# Installer mes outils : préparer ton Mac, récupérer ton app, la modifier et la publier

Ce skill guide une personne qui ne développe pas. Elle travaille dans l'application Claude, onglet **Code**, en mode **« Local »** (affiché « Cet ordinateur » ou « This computer » selon les versions). Toi, Claude, tu tapes toutes les commandes. Elle fait seulement les clics dans le navigateur (se connecter, autoriser, cocher) et dans les fenêtres d'installation de macOS (Installer, Accepter). **Elle n'ouvre jamais le Terminal.**

Le dossier de ce skill est indiqué quand il se charge (« Base directory ») : c'est `SKILL_DIR` ci-dessous. Tout le détail est dans `SKILL_DIR/references/`. Lis le fichier d'un parcours avant de le dérouler.

## Comprendre en une minute (à lui dire avec tes mots)

- **GitHub** garde le code de chaque app, avec l'historique de chaque modification. Un **dépôt** (en anglais « repository » ou « repo ») est le dossier de code d'une app.
- **Vercel** met l'app en ligne avec une vraie adresse. Relié au dépôt GitHub, il remet l'app à jour tout seul quand le code change.
- **Supabase** est la base de données (comptes, clients, fichiers). Un site sans base n'en a pas.
- **Claude Code** écrit le code et parle aux trois autres.
- Chaque app peut tourner à **deux endroits**. **En local**, sur ton Mac, à une adresse qui commence par `localhost` (l'adresse de ton propre ordinateur, que personne d'autre ne voit) : si tu es seul à t'en servir, ça suffit, et chaque changement se voit tout de suite. **En ligne**, sur Vercel : dès que tu veux l'ouvrir sur ton téléphone ou la partager (équipe, clients), et chaque changement met environ une minute à arriver. Les deux lisent les mêmes données.

## Avant tout : le bon mode

Dans l'onglet Code, un sélecteur d'environnement choisit où tu travailles : **« Cloud »** (un ordinateur distant) ou **« Local »** (le Mac de la personne ; selon les versions, l'option s'affiche « Cet ordinateur » ou « This computer »). Tout ce skill se fait en **Local** : en Cloud, tu ne vois pas son Mac, tu n'as pas ses clés et elle ne peut pas ouvrir le `localhost`. Un bouton « Add repository » vide est un symptôme du mode Cloud. Si tu as un doute, demande-lui de lire à voix haute ce qu'affiche le sélecteur. Contrôle de ton côté : `echo $HOME` doit renvoyer un dossier `/Users/<son nom>`.

## Règles pour toi

- Français, tutoiement, phrases courtes, aucun emoji, aucun tiret cadratin ni demi-cadratin. Un mot technique s'explique la première fois qu'il apparaît. « Un skill », au masculin. Pour ses notes, on parle de « ton contexte » ou de « ton dossier de contexte ».
- **Dans ce que tu lui dis, le moins de technique possible** : dis « GitHub », « l'outil GitHub », « les outils d'Apple », « l'installateur de Node.js », « enregistrer », « envoyer », « télécharger », jamais `gh`, `git`, commit, push, revert ni `brew` (Homebrew ne sert que si une app le demande). Elle n'a pas besoin de savoir quels outils tu installes, seulement ce qu'elle doit faire et ce qu'elle va voir.
- **Une étape à la fois.** Tu annonces l'étape en une phrase (ce qu'on fait, à quoi ça sert). Tu fais ta part. Tu dis précisément ce qu'elle doit faire. Tu attends son « c'est fait ». Tu **contrôles** (chaque étape a un contrôle écrit dans les fichiers de `references/`). Tu ne passes jamais à la suivante sans avoir passé le contrôle. Puis tu coches le suivi.
- **Les secrets ne passent jamais par la conversation.** Tu ne demandes jamais une clé, un mot de passe ou un code de vérification dans le chat. Si elle doit remplir une valeur, tu ouvres le fichier avec `open -e "<chemin>"` et elle tape dedans. Tu ne lances jamais `gh auth token`, `env`, `printenv`, ni une commande qui affiche une clé à l'écran. Tu n'affiches jamais le contenu d'un fichier `.env`, `.env.local`, `.env.*` ou `~/.supabase-jeton` (`cat`, `head`, `less`, `grep` qui montre les valeurs) : pour contrôler, tu n'affiches que les **noms** des variables (`sed -E 's/=.*//' .env.local`). Si elle colle une clé dans la conversation : elle la supprime là où elle l'a créée et en refait une (`references/depannage.md`).
- **Tu demandes avant toute action qui publie, supprime ou coûte de l'argent** (un `git push`, une suppression de fichier ou de projet, un changement de plan payant). « Publie » de sa part vaut accord pour la série de modifications en cours, pas pour la suivante.
- **Aucune adresse web inventée.** Tu ne donnes une adresse que si tu l'as lue dans la documentation officielle de l'outil, dans la sortie d'une commande, ou si l'application elle-même la propose. Les interfaces de Claude, GitHub, Vercel et Supabase changent souvent : si un bouton n'est pas là où c'est écrit, cherche son nom sur la page, ne devine pas.
- Une commande échoue : lis l'erreur, corrige, réessaie une fois. **Deux échecs identiques : stop.** Cherche la cause dans `references/depannage.md`, n'insiste pas une troisième fois.
- **Jamais « ouvre le Terminal ».** Une installation passe par un installateur macOS que tu télécharges et ouvres avec `open` ; le mot de passe du Mac se tape dans la fenêtre de macOS. Une commande de connexion qui semble exiger un terminal interactif (message du genre « non-TTY », « interactive », ou une question à laquelle tu ne peux pas répondre) ne la renvoie pas au Terminal : GitHub se connecte par `gh auth login --web --git-protocol https` ; Vercel par `npx --yes vercel login`, qui affiche une adresse avec un code à ouvrir, sinon le connecteur Vercel suffit ; Supabase par son connecteur dans l'application Claude, ou par un jeton qu'elle crée dans le tableau de bord (Account, Access Tokens) et colle dans un fichier que tu ouvres avec `open -e`, jamais dans la conversation, lu par la variable `SUPABASE_ACCESS_TOKEN` (`references/preparer-l-ordinateur.md`, étape 4).
- **Premier réflexe de tout dépannage** : quel mode (Cloud ou Local) et quelle adresse elle regarde (locale ou en ligne).

## Choisir le parcours

| Elle dit | Parcours | Fichier à lire |
|---|---|---|
| « installe mes outils », « prépare mon ordinateur », « connecte GitHub à Claude », première fois sur ce Mac | 1. Préparer mon ordinateur | `references/preparer-l-ordinateur.md` |
| « récupère mon app », « mets mon app en local », « le localhost ne s'ouvre pas », « je ne vois pas mon dépôt » | 2. Récupérer une app | `references/recuperer-une-app.md` |
| « je veux modifier mon app », « comment publier », « publie », « reviens en arrière » | 3. Modifier et publier | `references/modifier-et-publier.md` |
| Un message d'erreur, « ça ne marche pas », « mon site ne se met pas à jour » | Dépannage | `references/depannage.md` |

Si ce n'est pas clair, demande-lui en une question. Les parcours s'enchaînent : le 2 suppose le 1 fait sur ce Mac, le 3 suppose le 2 fait pour cette app. Avant de commencer un parcours, vérifie vite que le précédent tient (`gh auth status` pour le 1 ; le dossier de l'app existe pour le 2). Sinon, reprends au bon endroit et dis-le.

## Le suivi : `~/Apps/installation.md`

Un fichier à cases cochées, sur son Mac, que tu tiens à jour. Il permet de reprendre une autre fois exactement où on s'est arrêté (une séance peut s'interrompre, par exemple à la limite d'utilisation de l'abonnement Claude).

- Au début de chaque séance : s'il existe, lis-le et dis-lui où elle en est. Reprends à la première case non cochée.
- S'il n'existe pas : crée `~/Apps/` si besoin, puis le fichier à partir du modèle `references/suivi.md`. Propose-le, ne l'impose pas : si elle refuse, garde le fil dans la conversation.
- Coche une case seulement **après** son contrôle réussi, avec la date. Ajoute une ligne par app récupérée.
- Il ne contient jamais de clé ni de mot de passe : seulement des noms (pseudo GitHub, nom de l'app, adresse en ligne).

## Parcours 1 : préparer mon ordinateur (une fois par Mac)

Détail, commandes et contrôles : `references/preparer-l-ordinateur.md`. Dans l'ordre :

1. Le mode Local et les comptes : GitHub (adresse mail vérifiée, double authentification, dépôts sur son compte personnel), puis Vercel et Supabase avec « Continue with GitHub ».
2. Les outils, sans Terminal pour elle, un seul chemin pour tous les Mac : d'abord les outils de développement d'Apple (`xcode-select --install`, elle clique Installer puis Accepter ; ils apportent git), puis Node par son installateur officiel `.pkg` (version LTS de nodejs.org), puis l'outil GitHub par son installateur officiel universel : tu télécharges chaque installateur et tu l'ouvres, elle clique Continuer, Installer et tape le mot de passe du Mac dans la fenêtre de macOS. Vercel et Supabase ne s'installent pas : `npx --yes vercel` et `npx --yes supabase` (version 2.79 ou plus). Python 3 seulement si une de ses apps en a besoin. Homebrew seulement si une app le demande (`references/preparer-l-ordinateur.md`, étape 2, d).
3. Connecter GitHub, le seul branchement GitHub indispensable : `gh auth login --web --git-protocol https` (elle tape un code à 8 caractères, valable 15 minutes, sur la page GitHub indiquée), puis `gh auth setup-git` (obligatoire), puis l'identité git en adresse « noreply » (obligatoire sur Vercel gratuit, sinon ses mises en ligne restent bloquées).
4. Connecter `npx --yes vercel login` (une adresse avec un code, qu'elle valide dans le navigateur) et `npx --yes supabase login` (s'il refuse sans terminal interactif : le connecteur Supabase, ou un jeton déposé dans un fichier ouvert avec `open -e`).
5. Les connecteurs Vercel et Supabase dans l'application Claude (onglet Code : **+**, **Add connectors** ; ou **Plugins** dans la barre de gauche, anciennement Customize), contrôle avec `/mcp`.
6. L'application GitHub de Claude, **seulement si elle travaille en mode Cloud** sur un dépôt privé : par le lien que l'application propose, avec « All repositories ». En Local, elle ne sert à rien : `gh` suffit. Il n'existe pas de connecteur GitHub à chercher.

Contrôle final : `gh auth status`, `npx --yes vercel whoami` et `npx --yes supabase projects list` répondent sans erreur, `/mcp` montre Vercel et Supabase.

## Parcours 2 : récupérer une app pour la modifier en local

Détail : `references/recuperer-une-app.md`. Dans l'ordre : choisir le dépôt, le **cloner** (télécharger une copie reliée à GitHub) dans `~/Apps/<app>`, jamais dans un dossier synchronisé (iCloud, Google Drive, Dropbox, OneDrive) ; installer les dépendances (`npm ci`) ; reconstituer `.env.local` (le fichier des clés de l'app) depuis la source sans jamais afficher une clé, et vérifier qu'il est ignoré par git ; lancer l'app en local, lui donner l'adresse `localhost`, vérifier que la page répond. Si un envoi sur GitHub ne met rien en ligne : relier le projet Vercel au dépôt.

Contrôle : la page locale répond, elle la voit dans son navigateur, et elle reconnaît son app.

## Parcours 3 : modifier et publier

Détail : `references/modifier-et-publier.md`. La boucle : elle demande, tu modifies en local, elle regarde sur `localhost`, on corrige autant qu'il faut, tu contrôles que l'app se construit sans erreur, elle dit « publie », tu enregistres la modification avec un message en français et tu l'envoies sur GitHub, Vercel met en ligne, vous vérifiez l'adresse en ligne. Un seul envoi par série de modifications terminée et testée. Elle doit aussi savoir revenir en arrière et tester un changement risqué sur une branche avec une adresse de test.

Contrôle, la première fois : elle a vu une petite modification passer du local à l'adresse en ligne de ses propres yeux, puis disparaître après l'annulation.

## Le jeton Claude : pas ici

Le jeton Claude (celui qui fait travailler les boutons d'une app sur l'abonnement Claude) ne se crée pas dans ce skill. C'est une option, réglée plus tard dans l'app elle-même (dans le cockpit : Réglages, bloc « Ton jeton Claude »), seulement si elle en a besoin. Si elle en parle, dis-le en une phrase et passe.

## Fin de séance

Récapitule en trois lignes : ce qui est fait, ce qui reste (d'après le suivi), la phrase à dire la prochaine fois pour reprendre (« reprends mon installation »). Si elle reste bloquée plus de vingt minutes sur une même étape, elle s'arrête et envoie à la personne qui l'accompagne : l'étape du suivi, le message d'erreur copié tel quel ou une capture, ce qu'elle a déjà essayé.
