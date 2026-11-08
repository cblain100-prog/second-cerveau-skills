# Créer, se connecter, publier : la mécanique commune

Lu par `create-app` (étapes 7 à 10). Le cockpit et toute app bâtie sur le socle passent par les mêmes commandes du code livré (`npm run creer`, `npm run publier`). `CODE` = le dossier du code.

## Si quelqu'un lance pour une autre personne

(Un accompagnateur, un prestataire, un associé.)

- La création se fait sur l'ordinateur de la personne, avec SES clés dans SON `.env` (en séance ou en partage d'écran). Celui qui aide ne reçoit aucune clé.
- Pour qu'il intervienne ensuite, c'est la personne qui l'invite : collaborateur de SON dépôt `cockpit-<nom>` (GitHub, le dépôt, Settings, Collaborators, Add people), membre de son équipe Vercel seulement si besoin (chaque membre est facturé en Pro), et de son organisation Supabase si besoin (Organization settings, Team, Invite, rôle Developer). Il travaille alors avec ses propres connexions (`gh`, `vercel`, `supabase` connectés sur sa machine) : quand une clé manque dans `.env`, les commandes du cockpit utilisent la connexion de l'outil.
- Sans clé GitHub de la personne, le dépôt naît sur le GitHub de celui qui lance : il faut ensuite le transférer (elle accepte par mail sous 24 heures) puis relier son Vercel au dépôt, ce qui lui demande d'ajouter GitHub dans ses « Login Connections » Vercel. Mieux vaut obtenir sa clé GitHub avant.
- Personne en Vercel Hobby : les publications d'un tiers sont bloquées (auteur du commit hors de son équipe). Publier une copie sans historique git, ou la faire passer en Pro.
- Si le dossier de contexte de celui qui lance a un process pour ça (création pour un client, pièges déjà vécus), le lire avant de commencer.

## Créer (`npm run creer`)

D'abord une simulation, quelques secondes, rien n'est créé :

```
cd "$CODE" && npm run creer -- --simulation
```

Puis la vraie création, en arrière-plan (10 à 15 minutes), en suivant sa sortie et en donnant une ligne de nouvelles par étape :

```
npm run creer
```

Le dossier `$CODE` devient son dépôt : un seul commit neuf, envoyé sur GitHub (dépôt privé `cockpit-<nom>`) ; le `.env`, la fiche, `.creer/` et `node_modules` restent en dehors. Selon le code de sortie :
- **0** : en ligne, passe à la première connexion (section suivante).
- **3** : quelque chose à faire avant (une clé, une équipe) : explique, aide-la, relance la même commande. Rien n'a été créé.
- **2** : la fiche est refusée, chaque problème est listé : corrige avec elle, relance.
- **1** : une étape a échoué. Explique simplement, corrige (une permission de clé, un plan, l'application GitHub de Vercel), relance exactement la même commande : la création reprend à l'étape en échec, rien n'est créé en double. Après deux échecs identiques, arrête et montre le message. Cas connu : à l'étape « Créer ta base Supabase », un message « 2 project limit » veut dire qu'elle a déjà deux bases actives sans le plan Pro (toutes ses organisations comptent) : elle en met une en pause ou en supprime une qui ne sert plus dans Supabase, ou passe en Pro, puis tu relances. Ne change pas la fiche entre deux essais : la reprise serait refusée.

## Première connexion et double authentification

Elle se fait maintenant, avec toi, pas « plus tard » :

1. Ouvre le lien pour elle, sans le lire : `open -e "$CODE/.creer/premiere-connexion.txt"`. Elle clique le lien (valable une heure, une seule fois). Expiré : `npm run creer -- --nouveau-lien`, puis tu le rouvres.
2. Elle choisit son mot de passe (12 caractères au moins, une minuscule, une majuscule, un chiffre).
3. La mise en route s'ouvre : première étape « Sécurise ton compte ». Elle installe une application d'authentification sur son téléphone si elle n'en a pas (Google Authenticator, Microsoft Authenticator ou celle de son gestionnaire de mots de passe), scanne le QR code, tape le code à 6 chiffres, et range ses codes de secours. C'est obligatoire pour brancher Claude et pour les actions sensibles (banque, clés, coffre, équipe, IBAN, export).
4. Vérifie : `npm run creer -- --verifier-2fa` (il compte les facteurs actifs du compte admin, sans lire aucun secret). « Pas encore active » : reprends le point 3 avec elle. Si la vérification ne peut pas tourner, demande-lui de confirmer qu'elle a bien vu « Double authentification activée ».

## Son propre nom de domaine (si elle veut)

Explique en quelques lignes : son cockpit peut répondre sur sa propre adresse, par exemple `cockpit.sonentreprise.fr`.

- Pas encore de domaine : elle peut en acheter un sur Vercel (le projet, Settings, Domains, ou vercel.com/domains), réglé tout seul.
- Domaine déjà acheté ailleurs (OVH, Gandi, GoDaddy, Google, Ionos…) : on le relie depuis son registrar, sans jamais changer ses serveurs de noms (sinon sa messagerie tombe). Le plus simple : un sous-domaine (`cockpit.`) avec un enregistrement CNAME.

Avec ses clés, tu fais tout :

```
npm run creer -- --domaine cockpit.sonentreprise.fr
```

Premier passage : le domaine est ajouté au projet Vercel, et la commande affiche l'enregistrement à poser (type, nom, valeur exacte donnée par Vercel). Guide-la dans la zone DNS de son registrar (« Zone DNS », « Gérer les DNS ») : ajouter l'enregistrement, ne rien supprimer. Relance la même commande quelques minutes plus tard (jusqu'à quelques heures selon le registrar) : quand Vercel le voit, elle remet l'adresse du site dans Supabase (connexion et redirections, l'ancienne adresse gardée), dans les variables du cockpit, remet en ligne, et vérifie la page de connexion sur le domaine.

## Faire évoluer son app

À lui dire simplement, une fois :

- Son cockpit, c'est le dossier `$CODE` (et son dépôt privé sur GitHub). Pour le changer : ouvrir Claude Code dans ce dossier et demander, en français. Le fichier `AGENTS.md` du dossier explique tout à Claude.
- Avant de publier, Claude lance `npm run check` puis `npx next build` ; les deux doivent passer.
- Publier : un commit, puis `npm run publier` (il envoie sur GitHub avec la clé du `.env`, sans jamais l'afficher). Si Vercel est relié au dépôt, le cockpit se met à jour tout seul en deux minutes ; sinon `npm run publier` le met en ligne lui-même.
- Pour les mises à jour, la personne qui t'accompagne peut les faire pour toi si tu lui as confié tes clés ; sinon, elle te redonne le skill.
- Avec une nouvelle version de ce skill (son `modele/VERSION` change) : ouvrir Claude Code dans `$CODE` et lui demander d'appliquer la mise à jour du skill ; `AGENTS.md` dit comment (branche `cockpit-modele`, puis fusion, sans perdre ses propres changements).
