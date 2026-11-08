# Structure générée et gabarits des fichiers

Fichier de référence des skills `create-context` et `context-migrate`, appelé en Phase 3 (génération). C'est LA source de vérité de ce que l'installateur crée chez la personne. La doctrine complète (pourquoi cette forme, ce qui a été écarté) est tenue par l'auteur du pack ; ce fichier en est la version exécutable.

Règles de génération, valables pour tous les gabarits :

- Toujours les vraies réponses de la personne. Jamais de `[Prénom]` ni de crochet vide dans un fichier final ; une info absente s'écrit « non renseigné ».
- Jamais de tiret cadratin ni de demi-cadratin (les tirets longs) dans ce qui est écrit : virgule, deux-points, point ou parenthèses. Le trait d'union dans les mots composés reste permis.
- Une section dont le bloc d'interview n'a pas été fait reste présente, avec une ligne : « Non renseigné au setup. À compléter, ou relancer `/create-context` sur ce bloc. »
- Ne jamais écraser un fichier existant : compléter ou fusionner, et le dire en Phase 4.
- Un module (`Clients/`, `Equipe/`, `Skills/`, `Apps/`) n'est créé que s'il reçoit au moins un fichier réel. Exceptions assumées, créées vides pour que la personne voie où déposer : `0 Inbox/`, `2 Archives/`, `Docs/` des terrains de vie, et dans le business `Docs/charte/`, `Docs/offre/`, `Docs/templates/`.
- **Règle Apps : deux dossiers côte à côte, `Brain/` (le contexte) et `Apps/` (le code), qui se connaissent.** `~/Apps/<app>/` contient le code d'une app (Git et sauvegarde en ligne gérés par Claude, `.env` dedans). Dans le dossier de contexte, là où la personne veut voir son app (`Apps/` du terrain, `Clients/<client>/`…), Claude écrit la fiche `<app>.md` (`code: ~/Apps/<app>/`, rôle, URL, lancement, décisions). Dans chaque app, un `AGENTS.md` de trois lignes renvoie au dossier de contexte. Seule la fiche monte dans Drive : ni `node_modules`, ni `.env` chez l'équipe. Depuis le dossier de contexte, « bosse sur l'app X » suffit : Claude lit la fiche et va dans le code. Un dossier de code trouvé dans le dossier de contexte est déplacé vers `~/Apps/` et remplacé par sa fiche. Raccourci `<app>` vers le code à côté de la fiche : optionnel (Drive l'ignore), seulement si la personne veut voir le dossier dans le Finder, depuis son dossier de contexte.
- Aucun fichier seul à la racine d'un terrain : à part `AGENTS.md` (terrain business seulement) et `_context.md`, tout vit dans un module. `Docs/` n'a que des sous-dossiers et un `_index.md`.

---

## 1. L'arborescence

```
<dossier ouvert>/                     le dossier de contexte, le dossier ouvert lui-même (pas de sous-dossier Brain/)
├── AGENTS.md                          SEUL fichier lu automatiquement : qui est la personne, ses règles, sa mémoire, la carte, le routing
├── 0 Inbox/                           dépôt brut, trié par /tri-inbox
├── Skills/                            les skills du pack (create-context, context-migrate, create-app, save, revue-du-contexte, tri-inbox, grill-me, partager, nouveau-skill), VISIBLES ; jamais de vrai skill dans .claude/
├── 1 Terrains/
│   ├── <Business>/                    LE terrain business, celui qui se partage le jour où il y a une équipe
│   │   ├── AGENTS.md                  mode d'emploi du terrain (racine des employés)
│   │   ├── _context.md                offre, prix, client idéal, positionnement, métier, état du moment
│   │   ├── Clients/                   une entité = un dossier, à plat (clients, prospects, partenaires, prescripteurs)
│   │   │   ├── etat-pipeline.md       état daté : hot leads, prochaines étapes
│   │   │   └── historique-clients.md  index de tous les clients depuis le début
│   │   ├── Process/                   les façons de faire, un fichier par process, un sous-dossier par équipe (même seul)
│   │   │   ├── _index.md              la table équipe → process
│   │   │   ├── Sales/  Ops/  Finance/  Support/  RH/   (seulement ceux qui reçoivent un process)
│   │   │   └── Marketing/             _context.md (stratégie contenu), ton.md (la voix), regles.md (formats) + les process contenu
│   │   ├── Equipe/                    un dossier par personne qui travaille avec la personne (créé si équipe)
│   │   ├── Outils/
│   │   │   └── outils.md              où vit quoi : CRM, banque, facturation, messagerie, Drive ; noms des variables d'env, jamais les valeurs
│   │   ├── Skills/                    skills propres au business (créé quand le premier arrive)
│   │   ├── Apps/                      une fiche par app, <app>.md (code: ~/Apps/<app>/, rôle, URL, lancement, décisions) ; le code est dans ~/Apps/
│   │   └── Docs/                      TOUJOURS le dernier dossier, que des sous-dossiers par type
│   │       ├── _index.md
│   │       ├── charte/                charte-<marque>.md, logo, photos, bannières
│   │       ├── offre/                 programmes, tarifs, argumentaire
│   │       ├── templates/             modèles de documents (facture, devis, propale, compte rendu)
│   │       └── (marche/ marketing/ legal/ finance/ temoignages/ … ouverts quand de la matière arrive)
│   ├── Perso/                         terrain de vie : _context.md (identité, valeurs, mission, proches, rythme, vision, notes privées) + Docs/
│   ├── Admin/                         terrain de vie : _context.md (légal, banque, logement, charges, assurances) + Docs/ (pièces)
│   └── Santé/                         optionnel : _context.md (sommeil, sport, dossier médical) + Docs/
├── 2 Archives/                        ce qui est mort, en bloc
├── .claude/settings.json              le SEUL fichier caché du dossier de contexte (mémoire auto désactivée ; hooks de sauvegarde en ligne si la personne a dit oui).
│                                      Aucun skill là-dedans. Dans le dossier personnel de l'utilisateur, hors du dossier de contexte, un raccourci posé une fois :
│                                      ~/.claude/skills → Skills/ (Claude Code) et ~/.agents/skills → Skills/ (Codex). Un skill ajouté dans Skills/ est vu tout de suite.
├── .env                               clés API locales, jamais partagé
└── .gitignore
```

Ce qui n'existe plus par rapport à l'ancien schéma (2026-09-18) : `profil.md` et `memory.md` (fusionnés dans `AGENTS.md` et dans les `_context.md` de Perso et Admin), `2 Ressources/` (une ressource vit dans le terrain qui s'en sert), `3 Archives/` (devient `2 Archives/`), `branding.md` (devient `Docs/charte/charte-<marque>.md`), `Contenu/` et `Personal Brand` (c'est `Process/Marketing/` + `Docs/marketing/`), `ressources/` dans chaque terrain (c'est `Docs/`). Depuis le 2026-09-21 : plus de `Journal/` (une note déjà datée en frontmatter rend un journal séparé redondant ; tout va direct dans le terrain concerné).

---

## 2. Commandes de création

```bash
mkdir -p "0 Inbox" Skills "2 Archives" .claude
mkdir -p "$(dirname "$(pwd)")/Apps"     # le dossier jumeau, À CÔTÉ du dossier de contexte (même dossier parent) : le code, jamais dans Drive (règle Apps, skill /create-app)
B="1 Terrains/<Business>"
mkdir -p "$B/Clients" "$B/Process/Marketing" "$B/Outils" "$B/Docs/charte" "$B/Docs/offre" "$B/Docs/templates"
# une équipe par process seedé : Sales, Ops, Finance, Support, RH, seulement celles qui reçoivent un fichier
mkdir -p "1 Terrains/Perso/Docs" "1 Terrains/Admin/Docs"
# Santé seulement si demandé au Bloc G ; Equipe/ seulement si quelqu'un travaille déjà avec la personne
```

Nom du terrain business : l'orthographe donnée par la personne (accents, casse). Caractères interdits `/ \ : * ?` : demander une variante. Plus de 40 caractères : proposer un raccourci.

Fichiers techniques (ne jamais écraser, compléter) :

- `.claude/settings.json` : `{"autoMemoryEnabled": false}` (la mémoire du contexte est dans `AGENTS.md`, on évite les doublons). Les hooks de sauvegarde en ligne sont posés par `setup/install.sh` (si la personne dit oui) et appellent les scripts là où ils sont, dans `Skills/create-context/setup/scripts/`. C'est le seul contenu de `.claude/` : jamais de `.claude/skills/` ni de `.claude/scripts/` dans le dossier de contexte. Les skills sont rendus visibles par UN raccourci dans le dossier personnel (`~/.claude/skills → Skills/`, idem `~/.agents/skills` pour Codex), posé une fois par `link-skills.sh`.
- `.env` : en-tête commenté seulement, aucune vraie clé.
- `.gitignore` :

```
.env
.env.*
!.env.example
.DS_Store
node_modules/
__pycache__/
*.log
.claude/settings.local.json
.obsidian/workspace*.json
```

`.env` : exactement ces trois lignes de commentaire, rien d'autre :

```
# Tes clés d'accès aux outils (les « mots de passe » qui permettent à Claude d'utiliser un service).
# Une par ligne, sous la forme NOM=valeur. Exemple : OPENAI_API_KEY=sk-...
# Ce fichier reste sur ton ordinateur : il n'est jamais partagé ni sauvegardé en ligne.
```

---

## 3. `AGENTS.md` racine (le seul fichier auto-chargé)

**Ce fichier reste petit indéfiniment.** Cible 70 à 100 lignes, jamais plus. Il contient uniquement : une présentation courte, une arborescence courte (les dossiers racine, une ligne par terrain, jamais le détail des sous-dossiers), les 3 règles absolues, une poignée de règles universelles compactes (celles qui sont vraies dans TOUTE conversation, quel que soit le métier), et un routing d'une ligne par terrain vers le point d'entrée de CE terrain. **Tout ce qui grandit avec l'usage (routing métier détaillé, doctrine du domaine, corrections spécifiques à un sujet) vit dans le terrain business (§ 4.1, section Routing détaillé), jamais ici.** C'est ce terrain qui absorbe la croissance ; la racine ne bouge presque plus après le setup.

```markdown
# <Prénom> : contexte

Tu l'ouvres en lançant `claude` depuis ce dossier. Ce fichier est le seul lu automatiquement : il dit qui est <Prénom>, ses règles, et où vit chaque chose. Tout le reste se lit à la demande, dans les terrains.

## Qui est <Prénom> (résumé)

- <Âge>, <Ville>, valeur non-négociable : <valeur racine>.
- <Activité principale en une phrase>. [SI entrepreneur] Sous la marque <Marque>.
- Identité complète, agenda, légal → `_context.md` du terrain concerné (`1 Terrains/Perso/`, `1 Terrains/Admin/`).

## Structure du vault

```
<dossier>/
├── AGENTS.md              ce fichier, seul auto-chargé
├── 0 Inbox/                dépôt brut, vidé par /tri-inbox
├── Skills/                 les outils que <Prénom> te donne (save, tri-inbox, grill-me…)
├── 1 Terrains/              un dossier par domaine où <Prénom> opère
│   ├── <Business>/          business[, un des <N> business] : AGENTS.md = son point d'entrée
[│   ├── <Business 2>/        idem]
│   └── Perso/  Admin/  [Santé/]   terrains de vie
└── 2 Archives/              ce qui est mort, en bloc
```

Un terrain = un `_context.md` (ce qui y est vrai) + un `Docs/` (la matière). Le terrain business ajoute `Clients/`, `Process/`, `Outils/`, `Skills/`, `Apps/`, `Equipe/` et son propre `AGENTS.md` : c'est lui qui se partage le jour où quelqu'un rejoint l'équipe.

## Quel fichier pour quoi

- Règle valable partout → ce fichier. Règle et routing du business → `AGENTS.md` du terrain business.
- Ce qui est vrai aujourd'hui dans un domaine → son `_context.md`. Une façon de faire → `Process/`. Un client → `Clients/<slug>/`.
- Une info datée, un raisonnement, une recherche → une note dans `Docs/` (frontmatter `date` et `source`).

**Un `_context.md` ne se surcharge pas.** Il ne dit que ce qui est vrai aujourd'hui, puis où trouver les notes : jamais de journal daté, jamais d'ancienne version gardée « pour l'historique » (la sauvegarde git la garde), 150 lignes au plus. Ce qui déborde devient une note dans `Docs/` et laisse une ligne de renvoi. Même logique pour un `AGENTS.md` : 16 Ko au plus. Un garde-fou (`Skills/create-context/setup/scripts/garde-contexte.sh`) vérifie après chaque écriture et prévient quand ça déborde : désengorger dans la foulée.

## Règle #1 ABSOLUE : Une correction modifie la source, ne s'empile pas

Toute correction de <Prénom> (négation, « en fait », « plutôt », « je préfère », reproche) est bloquante : la traiter avant de continuer.

1. Appliquer la correction dans la réponse en cours.
2. Router vers la source de vérité : universelle (vaut dans toute conversation) → **reformuler ou remplacer** la règle correspondante dans la section Règles ou Technique ci-dessous, jamais en empiler une nouvelle à côté ; spécifique à un domaine ou au métier → le fichier-source du terrain business (son `AGENTS.md`, sa `_context.md`, ou le fichier de process concerné : créer la ligne si besoin).
3. Upsert : info nouvelle → ajouter ; info qui contredit l'existant → réécrire la ligne, l'ancienne version disparaît (jamais deux versions côte à côte, jamais « remplace X du … » ni section « historique »).
4. Confirmer où c'est parti.

Il n'y a pas de section « leçons récentes » ni de journal des corrections qui s'accumule ici : une correction universelle modifie directement une règle ci-dessous, elle ne s'ajoute jamais en paragraphe daté à part.

## Règle #2 ABSOLUE : Tout asset entrant devient une note atomique reliée

Quand <Prénom> donne un fichier, un lien ou lâche une idée réutilisable : extraire l'essentiel avec tes mots (jamais un copier-coller brut), créer une note atomique (1 idée, titre descriptif, frontmatter `date` et `source`), la ranger dans le bon terrain, la relier en `[[wikilinks]]` à 3-5 notes voisines (grep le vault). Si ça venait de `0 Inbox/`, sortir l'original. Confirmer : `✓ capturé dans <chemin>, relié à [[X]], [[Y]]`. Ce qui n'a pas de valeur réutilisable (filler, code) ne devient pas une note.

## Règle #3 : Fix de bon sens automatique

Problème évident et bas risque croisé en route (typo, chemin cassé, incohérence), même hors périmètre de la tâche : corriger directement sans demander, le dire dans le récap. La question reste pour les vraies décisions et les actions irréversibles ou tournées vers l'extérieur.

## Règles

- Exécuter sans demander confirmation, sauf action irréversible non demandée.
- Plan d'abord pour toute tâche à 3+ étapes ou décision d'architecture ; si ça déraille, stop et re-planifie.
- Ne jamais marquer une tâche terminée sans preuve du résultat, pas juste l'exécution de la commande.
- Bugs : cause racine, pas de rustine.
- Jamais de tiret cadratin ni de demi-cadratin (les tirets longs), ni de tiret en incise « mot - mot » : virgule, deux-points, point ou parenthèses à la place.
- Expliquer tout acronyme ou terme technique dès la première mention.
- Secrets : jamais dans le chat, jamais hardcodés, `.env` gitignored.
- Fin de tâche avec un livrable qui a une URL : toujours redonner le lien dans le récap.
- <Ce que les autres assistants font qui énerve <Prénom> (F6), formulé en règle>.
- <Ce qu'il/elle adore qu'ils fassent (F7), formulé en règle>.
- <Garde-fous de K2 valables dans TOUTE conversation, un par ligne : ex. jamais supprimer un fichier sans demander, jamais dépenser au-dessus de <seuil> sans validation. Les garde-fous propres au métier ou au business vont dans `Règles du terrain` du terrain business (§ 4.1), pas ici.>
- Ton conversationnel (<tutoiement ou vouvoiement>, <langue>, accents, emoji <on/off>, <bullets ou paragraphes>) d'après le Bloc F.

## Technique

- Jamais ouvrir un navigateur pour authentifier une API : fetch/token direct.
- Zéro clé API Claude par défaut (`ANTHROPIC_API_KEY`, SDK `anthropic`) : toujours `claude -p`.
- WebFetch pour tout le web, jamais demander à <Prénom> d'ouvrir un navigateur.
- Fichiers générés (PNG, PDF, exports) → `~/Downloads/`, jamais dans le vault.
- `/audit-mcp` avant d'installer un MCP communautaire ; `/audit-skills` avant un skill.
- Jamais d'Artifact (claude.ai) sans demande explicite : le vrai livrable, ouvert en local.
- Jamais ouvrir une note Obsidian automatiquement : donner le lien `obsidian://...` en texte, cliquable.
- Code : jamais dans ce dossier. Le code d'une app vit dans `<chemin réel du parent>/Apps/<app>/` (Git et sauvegarde en ligne gérés par moi) ; ici, une fiche `<app>.md` (`code:`, rôle, URL, lancement, décisions). « Bosse sur l'app X » : je lis la fiche et je vais dans le code.
- <garde-fous techniques additionnels que le deep-dive métier a fait remonter, s'il y en a ; sinon retirer cette ligne>

## Routing par terrain

- **<Business>** (<3-4 mots : ce qu'il couvre, ex. offre, clients, process, outils>) → `1 Terrains/<Business>/AGENTS.md`
[- **<Business 2>** (<idem>) → `1 Terrains/<Business 2>/AGENTS.md`]
- **Perso** (identité, proches, agenda, vision) → `1 Terrains/Perso/_context.md`
- **Admin** (légal, factures perso, logement) → `1 Terrains/Admin/_context.md`
[- **Santé** → `1 Terrains/Santé/_context.md`]
- **Capture rapide non triée** → `0 Inbox/`
- **Terrain ou client terminé** → `2 Archives/`
```

Le détail métier (process, ton/voix, charte, offre, facturation, outils, pipeline client…) n'apparaît jamais ici : il est généré directement dans `1 Terrains/<Business>/AGENTS.md`, section Routing détaillé (§ 4.1). Le skill `/save` lit d'abord ce fichier, puis descend dans le terrain concerné.

---

## 4. Terrain business

### 4.1 `1 Terrains/<Business>/AGENTS.md` (le mode d'emploi du terrain)

Sert le jour où quelqu'un ouvre ce dossier comme racine (partage Drive). Il doit se suffire à lui-même : les règles de ton y sont répétées, pas pointées vers la racine.

```markdown
# <Business> : mode d'emploi du terrain

Terrain business de <Prénom Nom> (<marque>). C'est le dossier qui se partage : quand quelqu'un rejoint l'équipe, il reçoit ce dossier via Google Drive et l'ouvre comme racine de Claude Code. Ce fichier est alors son point d'entrée.

## Lire en premier
1. `_context.md` : ce qui est vrai de la boîte (offre, prix, client idéal, positionnement, métier, état du moment).
2. `Clients/etat-pipeline.md` : où on en est (clients actifs, leads chauds, prochaines étapes).
3. `Outils/outils.md` : où vit quoi dans les outils. Jamais de valeur de clé dedans.
4. `Process/_index.md` : la table des façons de faire.
5. `AGENTS.md` lui-même, section Routing détaillé plus bas : le routing métier fin (process, ton, charte, offre, facturation…) vit ici, jamais dans le `AGENTS.md` racine du dossier de contexte.

## Carte du terrain
<arbre du terrain tel que généré, avec une ligne de description par dossier>

## Routing détaillé

Toute question métier ou tout routing spécifique au business atterrit ici, jamais dans le `AGENTS.md` racine (qui ne garde qu'une ligne par terrain). C'est aussi ici qu'une correction de domaine (Règle #1 de la racine) vient se ranger : upsert, jamais empilé.

- « Qu'est-ce que je dois faire aujourd'hui ? » → `Clients/etat-pipeline.md`
- Info sur un client, un prospect, un partenaire → `Clients/<slug>/` (brief.md + notes datées). Lire avant de répondre, écrire sur toute info nouvelle. [SI CRM] Les chiffres et l'état commercial fin restent dans <CRM> ; le dossier garde le résumé et les décisions.
- Comment on fait X (un process) → `Process/<Équipe>/<verbe>.md` ; index dans `Process/_index.md`
- Ton, voix, règles de contenu → `Process/Marketing/ton.md` et `regles.md` ; stratégie → `Process/Marketing/_context.md`
- Posts, scripts, vidéos, photos → `Docs/marketing/`
- Charte graphique → `Docs/charte/`
- Offre, prix, programmes → `_context.md` (décisions) et `Docs/offre/` (matière)
- Facturation, légal, RIB → `1 Terrains/Admin/_context.md` ; le process → `Process/Finance/facturer.md` ; modèles → `Docs/templates/`
- Où vit un outil, un identifiant, une variable → `Outils/outils.md`
- Coder, modifier ou lancer une app → lire sa fiche `Apps/<app>.md` (ou `Clients/<client>/<app>.md`) et aller dans `~/Apps/<app>/`
- Créer ou modifier un skill propre au métier → `Skills/<nom>/SKILL.md`, process source dans `Process/<Équipe>/`
<une ligne de plus par sujet métier que le deep-dive (Bloc D) ou un archétype de la bibliothèque a fait remonter>

Cette section grandit avec l'usage : c'est elle qui absorbe le routing détaillé, pas le `AGENTS.md` racine.

## Règles du terrain
- Aucun fichier seul à la racine : à part `AGENTS.md` et `_context.md`, tout vit dans un module. `Docs/` n'a que des sous-dossiers par type, carte dans `Docs/_index.md`.
- Info client : `Clients/<slug>/` est la source de vérité. Une entité = un dossier, à plat (clients, prospects, partenaires). `brief.md` (qui, contrat, interlocuteurs, décisions, où on en est) + notes datées `YYYY-MM-DD-<equipe>-sujet.md`. Jamais les mails bruts. Client terminé → `2 Archives/clients/` à la racine du dossier de contexte.
- Un process = une suite d'étapes qu'on refait, nommé par le verbe (`facturer.md`), gabarit : quand, qui, étapes, outils, pièges, skill associé. Une décision va dans `_context.md`, un modèle dans `Docs/templates/`, le mode d'emploi d'un outil dans `Outils/outils.md`.
- Process ≠ skill : le process est la façon de faire en mots ; le skill (`Skills/<nom>/SKILL.md`) est sa version exécutable. Tout skill pointe vers un process.
- Le contenu (posts, vidéos, newsletter) n'est pas un module : ses process et sa voix sont dans `Process/Marketing/`, sa matière dans `Docs/marketing/`.
- Pas de `Journal/` ni d'inbox dans ce terrain : un membre d'équipe écrit directement dans `Clients/<slug>/` ou dans son `Process/<Équipe>/`.
- [SI entrepreneur] Facturation : émetteur <nom légal>, jamais le nom de la marque seule. Règles → `Process/Finance/facturer.md`.
- Secrets : jamais de valeur de clé dans ce dossier. `.env` local à la racine du dossier de contexte, `Outils/outils.md` documente seulement les noms.
- Code : jamais ici. Le code d'une app vit dans `~/Apps/<app>/`, le dossier jumeau, à côté du dossier de contexte ; ici on trouve sa fiche `<app>.md` (`code:`, rôle, URL, lancement, décisions). Claude fait ça tout seul à chaque app créée ou reprise.
- Ton et forme, valables pour tout ce qui sort de ce dossier : <tutoiement ou vouvoiement>, <langue>, <direct ou bienveillant>, <bullets ou paragraphes>, emoji <on ou off>. Jamais de tiret cadratin ni demi-cadratin (les tirets longs) ni de tiret en incise : virgule, deux-points, point ou parenthèses. Dans un message client (mail, WhatsApp) : jamais de tirets pour lister ; à la place une flèche `→` ou un retour à la ligne.
- Garde-fous : <les garde-fous K2 qui concernent le business : jamais envoyer à un client sans relecture, jamais publier sans validation, etc.>

## Le jour où il y a une équipe
Partager ce dossier via Google Drive, rien d'autre. Permissions dans l'ordre : le terrain en Lecteur pour tous ; `Clients/` et `Docs/` en Éditeur pour tous ; `Process/<Équipe>/` en Éditeur pour l'équipe ; `Process/Finance/` et `Docs/finance/` héritage coupé. Chaque membre ajoute un raccourci vers ce dossier dans son Mon Drive, le met en miroir, et l'ouvre comme racine de Claude Code. Détail → `Process/RH/integrer-un-collaborateur.md` (écrit le jour où quelqu'un arrive, avec le skill /grill-me si besoin).
```

### 4.2 `1 Terrains/<Business>/_context.md`

```markdown
# <Business> : contexte

Ce qui est vrai de la boîte aujourd'hui. Mis à jour à chaque décision (Règle #1), jamais empilé, 150 lignes au plus : un raisonnement ou un détail qui grossit part en note dans `Docs/` avec une ligne de renvoi ici. L'état opérationnel daté est dans `Clients/etat-pipeline.md`.

## En une phrase
<Ce que fait la boîte, pour qui, comment elle gagne de l'argent.>

## Offre
- <Offre principale> : <prix>, <durée>, <ce qui est livré>
- <Autres offres avec prix, ou « offre unique »>

## Client idéal
<E2 ou D : qui, taille, secteur, problème principal.>

## Positionnement et angle
<D5 : ce que la personne fait différemment, ses convictions, ce sur quoi elle ne transige pas.>

## Process de vente
<E5 en 3 à 5 étapes : d'où vient le lead, comment il devient client.>

## Métier (<archétype ou sur-mesure>)
- Acteurs récurrents : <fournisseurs, prescripteurs, plateformes, partenaires>
- Outils / stack : <liste> (détail et identifiants → `Outils/outils.md`)
- Chiffres qui comptent : <KPIs>
- Cycle et saisonnalité : <pics, creux, échéances>
- Livrables récurrents : <liste>
- Contraintes et déontologie : <réglementation, ce qu'on ne peut pas promettre>
- Tâches répétitives à déléguer en priorité : <les 3 de D8>

## Équipe
<« <Prénom> seul » ou une ligne par personne : prénom, rôle, depuis quand ; dossier dans `Equipe/<prenom>/`>

## Concurrents observés
<J5 ou « non renseigné »>

## Objectifs 3 mois
<K1>

## État du moment (<date du setup>)
<Deux ou trois lignes : ce qui occupe la boîte cette semaine, le terrain principal du moment si plusieurs.>
```

### 4.3 `Clients/etat-pipeline.md` et `Clients/historique-clients.md`

```markdown
# État du pipeline

Fichier daté, réécrit à chaque changement (pas un journal). Lu en premier pour « qu'est-ce que je dois faire aujourd'hui ? ».

## <date du setup>

### Clients actifs
<liste ou « aucun pour l'instant » ; si un CRM existe : « la liste vit dans <CRM>, ici seulement ceux qui demandent une action cette semaine »>

### Leads chauds
<liste : nom, d'où il vient, prochaine étape, date>

### Prochaines étapes
- <action, échéance>
```

```markdown
# Historique des clients

Index de toutes les entités accompagnées depuis le début. Une ligne par client : nom, période, offre, résultat, dossier.

| Client | Période | Offre | Résultat | Dossier |
|---|---|---|---|---|
| <ceux que la personne a cités, sinon vide> | | | | `Clients/<slug>/` |
```

Si la personne a cité des clients actifs au setup : créer `Clients/<slug>/brief.md` pour chacun avec ce qui a été dit (qui, contrat, où on en est), sans inventer. Si un CRM existe, `brief.md` pointe dessus pour les chiffres.

### 4.4 `Process/_index.md` et les process seedés

```markdown
# Process : index

Un fichier = une façon de faire, nommé par le verbe. Gabarit : quand, qui, étapes, outils, pièges, skill associé. <Prénom> est seul, mais chaque process est rangé dans l'équipe qui le portera le jour où elle existe.

| Équipe | Process |
|---|---|
| Sales | <liste des fichiers> |
| Ops | <liste> |
| Finance | <liste> |
| Marketing | <liste> ; doctrine → `Marketing/_context.md`, `ton.md`, `regles.md` |
| Support | <liste ou ligne absente> |
| RH | <liste ou ligne absente> |

Ce qui n'est pas un process : une décision (`_context.md`), une info client (`Clients/<slug>/`), un modèle (`Docs/templates/`), le mode d'emploi d'un outil (`Outils/outils.md`).
```

Gabarit d'un process seedé (rempli avec ce que la personne a dit ; les étapes qu'elle n'a pas décrites s'écrivent « à préciser », jamais inventées) :

```markdown
# <Verbe + objet, ex. Facturer un client>

Quand : <déclencheur>
Qui : <Prénom> (solo) / <Équipe> le jour où elle existe
Étapes :
1. <…>
2. <…>
Outils : <ceux cités, détail dans `Outils/outils.md`>
Pièges : <ce que la personne a signalé, contraintes du métier>
Skill : <aucun pour l'instant, ou `Skills/<nom>` si le pack en fournit un>
```

Les process à seeder par archétype sont listés dans `interview.md` (bibliothèque d'archétypes). Hors bibliothèque : 5 à 8 process déduits des livrables récurrents.

### 4.5 `Process/Marketing/`

- `_context.md` : stratégie contenu (canaux, promesse centrale, rythme, ce qui ramène des clients), d'après D et E. Si la personne ne fait pas de contenu : trois lignes qui le disent, et les canaux d'acquisition réels.
- `ton.md` : la voix, extraite des écrits réels (F8) quand il y en a. Sections : sources analysées, vocabulaire et expressions récurrentes, rythme et structure, tics et signatures, registre, à éviter, vocabulaire métier (D6). Si aucun écrit fourni : ce qui a été dit en F, plus la mention « à affiner avec 2 ou 3 écrits réels ».
- `regles.md` : les règles de forme des livrables (posts, emails, documents) : longueur, structure, interdits (tirets, emoji selon F5), signature, CTA.

### 4.6 `Outils/outils.md`

```markdown
# Outils : où vit quoi

Un outil = une ligne : à quoi il sert, où on le trouve, comment il est organisé dedans. Les clés d'API vivent dans `.env` à la racine du dossier de contexte ; ici on ne note que le NOM de la variable.

| Outil | Rôle | Accès | Organisation / notes |
|---|---|---|---|
| <CRM> | clients, deals | <URL ou chemin> | <ce qu'on y trouve, comment c'est rangé> |
| <facturation> | factures, devis | <URL> | numérotation <AAAA-MM-NNN>, modèle dans `Docs/templates/` |
| <banque> | RIB, encaissements | RIB → <là où la personne a dit qu'il est rangé (E7)> | |
| <messagerie> | mails | | |
| <Drive / stockage> | fichiers lourds (vidéos, exports) | <chemin> | ce qui ne va pas dans le dossier de contexte |
| <outils métier> | | | |

## Variables d'environnement (noms seulement)
- <NOM_VARIABLE> : <à quoi ça sert>
```

### 4.7 `Docs/_index.md` et sous-dossiers

```markdown
# Docs : la carte

La matière du terrain, la référence qu'on va chercher quand on en a besoin. Jamais de fichier seul à la racine de `Docs/` : que des sous-dossiers par type. Un document qui ne rentre nulle part crée son sous-dossier et sa ligne ici.

| Sous-dossier | Ce qu'on y trouve |
|---|---|
| `charte/` | identité visuelle : `charte-<marque>.md` par marque, logos, photos, bannières |
| `offre/` | programmes, tarifs, argumentaires, pages de vente |
| `templates/` | modèles de documents : facture, devis, proposition, compte rendu |
| <autres ouverts au setup : `marketing/` (posts, scripts), `legal/`, `temoignages/`, `fournisseurs/`…> | |
```

`Docs/charte/charte-<marque>.md` (une par marque, d'après le Bloc V) :

```markdown
---
date: <date>
source: <chemin ou lien du document de charte fourni, ou « interview »>
---
# Charte : <Marque> (ou « Personnel, <Prénom Nom> »)

## Logo
<chemin de chaque version : fond clair, fond foncé, monochrome, icône ; ou « à créer »>
## Couleurs
- Principale : <#hex ou nom>
- Secondaire : <…>
- Accent : <…>
## Typographie
- Titres : <police>
- Texte : <police>
## Photos et bannières
<chemins ou liens ; ou « à créer »>
## Style
<V7 en 1 ou 2 mots, et ce que ça interdit>
## Chantiers
<ce qui est « à créer »>
```

Les fichiers de charte fournis (logo, photos) se copient dans `Docs/charte/` avec un nom explicite ; un document de charte volumineux (PDF, brand book) reste où il est et la note pointe dessus.

`Docs/templates/` : chaque modèle fourni (E8) y est copié ; sa nomenclature et ses mentions sont reprises dans `Process/Finance/facturer.md` et dans `1 Terrains/Admin/_context.md`.

### 4.8 `Equipe/<prenom>/` (si G4 a donné quelqu'un)

`Equipe/<prenom>/fiche.md` : rôle, depuis quand, périmètre, outils auxquels la personne a accès, ce qu'elle porte dans `Process/`. Et `Process/RH/integrer-un-collaborateur.md` seedé avec les étapes du partage Drive.

### 4.9 `Apps/<app>.md` dans le terrain (la fiche d'une app)

Une par app, là où la personne veut voir son app (`Apps/` du terrain, `Clients/<client>/`…). Le code, lui, est dans `Apps/<app>/` à côté du dossier de contexte.

```markdown
---
date: <date>
code: <chemin réel>/Apps/<app>/        (le dossier jumeau, à côté du dossier de contexte ; jamais dans Drive)
url: <où l'app tourne : Vercel, VPS, localhost:port ; ou « pas encore déployée »>
---
# <Nom de l'app>

## À quoi elle sert
<une à trois lignes, pour qui, quel problème>

## Comment on la lance
<« dis à Claude : bosse sur <app> » ; ou la commande si la personne est à l'aise>

## Décisions produit
- <date> : <décision>

## État
<en construction / en prod / en pause>, prochaine étape : <…>
```

Le `AGENTS.md` du dossier de code (`Apps/<app>/AGENTS.md`, écrit par Claude quand il crée l'app) tient en trois lignes : ce que fait l'app, « le contexte business est dans `<chemin réel du dossier de contexte>/1 Terrains/<Business>/` », et « Git et sauvegarde en ligne gérés ici, jamais de clé dans le dossier de contexte ». Toujours le chemin réel, jamais `~/Brain/` : le dossier de la personne ne s'appelle pas forcément Brain.

### 4.10 Gabarits complémentaires (tous avec frontmatter `date`, `source: create-context`)

**Un process de plus pour chaque livrable ou tâche cités hors liste.** La liste de l'archétype est un plancher : si la personne cite un livrable récurrent ou une tâche à déléguer qui n'y est pas (une newsletter, des relances d'impayés), c'est un process de plus, dans l'équipe qui le porte, au gabarit § 4.4.

`Docs/offre/<offre-en-kebab>.md` (une par offre citée en E3) :

```markdown
# <Nom de l'offre>
Prix : <…>. Durée / format : <…>. Ce qui est livré : <…>.
Pour qui : <client idéal, une ligne>. Ce que ça remplace ou évite : <…>.
Comment on la vend : <E5 en une ligne>. Page ou document de vente : <lien, ou « à créer »>.
```

`Process/Ops/methode/_context.md` (archétype coach, agence, consultant : la doctrine de l'accompagnement ou de la prestation, ce qui ne change pas d'un client à l'autre) :

```markdown
# Méthode <Nom>
## Le principe
<l'angle unique D5, en trois lignes>
## Les étapes, du premier contact au bilan
1. <…> (durée, ce qui est produit)
## Ce qu'on ne fait jamais
<contraintes, déontologie, ce qu'on ne promet pas>
```

`Process/Marketing/_context.md` :

```markdown
# Marketing : ce qui est vrai
Canaux : <liste, celui qui ramène des clients en premier>. Rythme : <…>. Promesse centrale du contenu : <…>.
Ce que le contenu doit provoquer : <prise de contact, inscription, appel…>. Où vit la matière : `Docs/marketing/`.
```

`Process/Marketing/ton.md` :

```markdown
# La voix de <Prénom>
Sources : <écrits fournis en F8, ou « aucun écrit fourni, à affiner avec 2 ou 3 posts réels »>
Registre : <tutoiement ou vouvoiement, direct ou chaleureux, langue>. Phrases : <courtes / longues>, <une idée par ligne…>.
Vocabulaire et expressions : <D6, les mots du métier et les siens>. À éviter : <emoji, jargon, tirets, formules creuses…>.
Signature ou tic reconnaissable : <…, ou « aucun »>.
```

`Process/Marketing/regles.md` :

```markdown
# Règles de forme
Post : <longueur, structure, accroche, appel à l'action, interdits>.
Mail et message : <texte continu, pas de tirets pour lister, flèche ou retour à la ligne>.
Document (proposition, compte rendu) : <titres, longueur, ce qu'on met toujours à la fin>.
Toujours : jamais de tiret cadratin ; <emoji on/off selon F5> ; relecture avant envoi.
```

`Clients/<slug>/brief.md` (un par client cité au setup, sans inventer) :

```markdown
# <Nom>
Qui : <personne, société, rôle>. Depuis : <date>. Offre : <laquelle, prix>. Interlocuteurs : <…>.
Où on en est : <une ligne>. Prochaine étape : <…>.
Décisions : - <date> : <…>
Chiffres et suivi fin : <CRM, ou « ici »>.
```

**Modèle décrit sans fichier** (E8 : la personne explique sa facture sans la donner) : écrire `Docs/templates/modele-<type>.md` avec ce qui a été dit (numérotation, mentions, ordre des blocs) et la ligne « modèle réel à déposer dans 0 Inbox pour remplacer cette description ».

---

## 5. Terrains de vie

### 5.1 `1 Terrains/Perso/_context.md`

```markdown
# Perso : contexte

Qui est <Prénom> en détail. Lu à la demande (planning, proches, décisions de vie, ton personnel). Jamais partagé.

## Identité
<A : prénom, nom, âge, ville, situation>
## Proches
<A5 : une ligne par personne>
## Valeurs et mission
<B : valeur racine, autres valeurs par ordre, mission, image de soi>
## Parcours
<C : études, premiers jobs, timeline pro>
## Semaine type et créneaux protégés
<H : lever, coucher, routine, créneaux non négociables, sport, alimentation, pratique mentale>
## Vision et mentors
<J : projets 6 mois, vision 3 à 5 ans, carences, mentors>
## Finances (<mois année>)
<I : revenu, cibles, patrimoine en ordre de grandeur, dettes ; ou « non renseigné »>
## Notes privées (à ne jamais publier ni mentionner, sauf demande explicite)
<K3 ou « rien »>
```

### 5.2 `1 Terrains/Admin/_context.md`

```markdown
# Admin : contexte

Le légal et l'administratif. Lu à la demande (facture, document officiel, contrat).

## Identité légale
- Nom légal sur les factures : <E6>
- Statut : <EI, SASU…>
- SIRET : <…>
- TVA : <assujetti / franchise, mention exacte>
- Qualité : <…>
- Email et adresse professionnels : <…>
## Banque
- RIB : <où il est rangé, jamais les numéros ici>
## Logement, mobilité, charges
<I6, I7, I8 ou « non renseigné »>
## Pièces
`Docs/` : contrats, attestations, justificatifs (déposer ici, une ligne par pièce ajoutée).
```

### 5.3 `1 Terrains/Santé/_context.md` (optionnel)

Sommeil, sport (quoi, fréquence, coach), alimentation, suivi médical si donné ; `Docs/` pour les ordonnances et comptes rendus.

---

## 6. Message de fin d'installation

Pas de fichier journal (abandonné le 2026-09-21 : une note déjà datée en frontmatter rend un journal séparé redondant). Ce récap se DIT à la personne, dans le chat, à la fin de la Phase 4 :

- Installé dans `<pwd>` via `/create-context` [ou `/context-migrate`].
- Terrain business : <Business> (<archétype>), process seedés : <liste>.
- Terrains de vie : Perso, Admin[, Santé].
- Charte : `1 Terrains/<Business>/Docs/charte/charte-<marque>.md` (<complète / à créer>).
- Assets intégrés : <voix, charte, modèles ; ou « aucun »>.
- [SI migrate] Contexte précédent archivé dans `2 Archives/contexte-pre-migration-<date>/` ; détails non repris : <liste ou « aucun »>.

Puis les prochaines étapes :
- Ouvrir le dossier dans Obsidian (Fichier → Ouvrir un dossier).
- Première vraie discussion : `cd <pwd>` puis `claude`, et demander « qu'est-ce que je dois faire aujourd'hui ? ».
- Compléter les process marqués « à préciser ».
- Déposer dans `0 Inbox/` tout ce qui traîne (docs, exports, notes) puis taper `/tri-inbox`.
- En fin de session : `/save`.

---

## 7. Contrôles avant la Phase 4 (obligatoires)

Ne pas annoncer « installé » sans ces contrôles, chacun exécuté et lu :

Ces commandes tournent dans zsh comme dans bash (motifs quotés, `/usr/bin/grep` natif : le `grep` du PATH peut être un autre outil). `B` est le nom exact du terrain business.

```bash
B="1 Terrains/<nom du terrain business>"
G=/usr/bin/grep
EXCL='^(\./)?(Skills|\.claude)/'
# 1. aucun placeholder oublié : dans un fichier généré, aucun <Mot> commençant par une majuscule ni aucun [Prénom]
$G -rnE '<[A-ZÂÉÈÊ][^>]*>|\[(Prénom|Nom|Marque|Ville|Âge|date)\]' --include='*.md' . | $G -vE "$EXCL" | head
# 2. aucun cadratin dans un fichier généré
$G -rn $'\u2014\|\u2013' --include='*.md' . | $G -vE "$EXCL" | $G -v cadratin | head
# 3. chaque terrain a son _context.md, le business a son AGENTS.md et son _index de process
for t in "1 Terrains"/*/; do [ -f "$t/_context.md" ] || echo "MANQUE _context.md : $t"; done
[ -f "$B/AGENTS.md" ] || echo "MANQUE $B/AGENTS.md"; [ -f "$B/Process/_index.md" ] || echo "MANQUE $B/Process/_index.md"
# 4. aucun fichier seul à la racine de Docs/ du terrain business (les terrains de vie ont des pièces à plat, c'est prévu)
find "$B/Docs" -maxdepth 1 -type f ! -name _index.md | head
# 5. AGENTS.md racine sous 100 lignes (cible 70-90 ; il reste petit indéfiniment)
wc -l AGENTS.md
# 6. les skills du pack sont dans Skills/, le raccourci du dossier personnel pointe dessus, et .claude/ ne contient (au plus) que settings.json
ls Skills/ ; readlink ~/.claude/skills ; readlink ~/.agents/skills ; ls -A .claude/ 2>/dev/null
# 7. aucun _context.md ni AGENTS.md qui déborde (le garde-fou renvoie 0 pour chacun)
find . -name _context.md -o -name AGENTS.md | $G -vE "$EXCL" | while read -r f; do printf '{"tool_input":{"file_path":"%s"}}' "$PWD/${f#./}" | bash Skills/create-context/setup/scripts/garde-contexte.sh 2>/dev/null || echo "DÉBORDE : $f"; done
```

Attendu : 1, 2 et 4 vides ; 3 sans « MANQUE » ; 5 sous 100 ; 7 sans « DÉBORDE » ; 6 : les deux `readlink` renvoient le chemin de `Skills/` (ou, si l'utilisateur avait déjà des skills à lui, un raccourci par skill dedans), et `.claude/` est vide ou ne contient que `settings.json`. Un contrôle qui échoue se corrige avant de passer à la Phase 4. Le résultat est dit à la personne en une ligne (« 7 vérifications passées »).
