# Parcours 3 : modifier et publier

Prérequis : l'app est récupérée sur ce Mac (parcours 2) et la page locale répond. Elle ouvre le dossier de l'app dans l'onglet Code, mode Local (« Cet ordinateur »). Un dossier, une app, une séance.

Tu lui expliques cette boucle avec un exemple tiré de son app, puis vous la faites ensemble sur une vraie petite modification. Tu ne fais pas l'exercice à sa place : elle formule, tu guides.

## Début de séance

1. Si l'app a un mode d'emploi (`AGENTS.md`, `CLAUDE.md`, `README.md`), lis-le : il peut avoir ses propres commandes de vérification et de publication. Elles passent avant celles de ce fichier.
2. Récupère les dernières modifications faites ailleurs (un autre ordinateur, quelqu'un qui l'aide) : `git pull`. Si `git status` montre des modifications locales non enregistrées, dis-le avant de tirer quoi que ce soit.
3. Lance l'app en local (parcours 2, section 5) et redonne l'adresse `localhost`.

## Comment demander (à lui apprendre)

- **Une chose à la fois**, avec le résultat voulu : « Sur la page d'accueil, ajoute mon numéro de téléphone sous le titre », pas « améliore l'accueil ».
- « **Avant de coder, dis-moi en trois lignes ce que tu vas changer.** » Elle peut refuser avant que quoi que ce soit bouge.
- Pour la forme : une capture d'écran glissée dans la conversation vaut mieux que dix phrases.
- Pour comprendre sans risque : « Explique-moi comment ça marche, sans rien changer. »
- « Si ce n'est pas clair, pose-moi la question avant de coder. »

## La boucle, à chaque modification

1. **Demander.** Tu modifies les fichiers du dossier, sur le Mac. Tu dis en une phrase ce que tu as changé.
2. **Voir en local.** Elle regarde sur l'adresse `localhost` (le serveur de développement recharge tout seul la plupart du temps ; sinon tu le relances). Toujours : « l'adresse locale, pas l'adresse en ligne ».
3. **Corriger.** « Plus petit », « pas là », « remets comme avant » : autant de fois qu'il faut, rien n'est en ligne.
4. **Contrôler.** Tu vérifies que l'app se **construit** (le « build » : la fabrication de la version finale que Vercel mettra en ligne) sans erreur. Regarde la rubrique `scripts` de `package.json` : lance les vérifications qui existent (`lint`, `check`, `typecheck`, `test`) puis `npm run build`. Tu dis le résultat. Une erreur ici serait une erreur en ligne : on corrige avant de publier.
5. **Publier.** Seulement quand elle dit « publie » (ou « mets en ligne »). Avant, montre en deux lignes ce qui part (`git status --short` : la liste des fichiers modifiés). Vérifie qu'aucun fichier de clés n'y figure. Puis :

```
git add -A
git commit -m "<ce qui change, en français, court, au présent>"
git push
```

Un **commit** enregistre la modification dans l'historique, avec son message (« Ajoute le téléphone sous le titre de l'accueil »). Le **push** l'envoie sur GitHub.
6. **Vercel met en ligne.** Relié au dépôt, il reconstruit et publie en deux minutes environ. Suis l'état avec le connecteur Vercel ou `npx --yes vercel ls <projet>` : attendre « Ready ». Si l'état est `Error`, lis le journal de construction (connecteur Vercel, ou Vercel, le projet, Deployments, le déploiement, Build Logs) avant toute autre tentative. Si l'état est `BLOCKED` ou si aucun déploiement n'apparaît : `depannage.md`.
7. **Vérifier en ligne.** `curl -s -o /dev/null -w "%{http_code}\n" <adresse en ligne>` doit répondre 200, puis elle ouvre l'adresse en ligne et voit sa modification. Si elle voit l'ancienne version : rechargement forcé de la page (Cmd + Maj + R).
8. **Garder la mémoire.** Si une décision a été prise (« le téléphone reste sous le titre, pas dans le pied de page »), propose de la noter dans son dossier de contexte, ou dans le `AGENTS.md` de l'app. La prochaine fois, Claude ne défera pas ce choix.

**Un seul envoi par série de modifications terminée et testée**, pas un à chaque retouche. Chaque envoi déclenche une construction chez Vercel : sur le plan gratuit elle compte dans des quotas mensuels, sur un plan payant elle se paie. Et un historique propre se relit mieux.

## Revenir en arrière (elle doit le savoir avant d'en avoir besoin)

1. **En ligne, tout de suite** : Vercel, le projet, **Instant Rollback** (sur la version en ligne, ou menu à trois points dans **Deployments**). C'est immédiat. Sur le plan gratuit (Hobby), on ne revient qu'au déploiement juste avant. « Promote to Production » n'est pas un retour en arrière : il reconstruit une preview. Le code sur GitHub, lui, n'a pas bougé.
2. **Puis dans le code** : sur son accord, `git revert --no-edit HEAD` (crée un commit qui annule le dernier, sans effacer l'historique), contrôle du build, puis `git push`. Sans ce revert, le prochain envoi remettrait l'erreur en ligne.
3. Après un retour en arrière, les envois suivants sur `main` ne passent plus en ligne tout seuls (doc Vercel, Instant Rollback). Une fois le code réparé et publié, dis-lui de cliquer **Manage** sur la vignette de la version en ligne, de choisir le nouveau déploiement, puis **Confirm** (doc Vercel, « Undo a rollback »).
4. Une donnée effacée dans la base ne revient pas par ce chemin : seule une sauvegarde la répare (sur le plan gratuit de Supabase, il n'y a pas de sauvegarde automatique).

## Un changement risqué : une branche et une adresse de test

Pour un gros changement (une nouvelle page, un nouveau formulaire, un changement de structure) : « Publie d'abord sur une branche. » Une **branche** est une version parallèle du code ; la branche principale (`main`) reste intacte.

1. `git switch -c essai-<sujet>` avant de modifier.
2. La boucle habituelle en local.
3. À son « publie sur la branche » : commit, puis `git push -u origin essai-<sujet>`.
4. Vercel construit une **preview** : une adresse de test séparée, qui ne touche pas à la version en ligne. Lis l'adresse dans le connecteur Vercel ou `npx --yes vercel ls <projet>`. Elle peut lui demander de se connecter à Vercel pour la voir : c'est une protection normale.
5. Elle valide l'adresse de test. Puis, à son « publie » : `git switch main && git pull && git merge essai-<sujet> && git push`. Vérifie en ligne comme d'habitude.
6. Elle abandonne l'essai : `git switch main`, et la branche est supprimée sur son accord (`git branch -D essai-<sujet>`, puis `git push origin --delete essai-<sujet>`). Un essai abandonné ne reste jamais dans le code.

## La base de données (si l'app en a une)

- Pour regarder sans risque : une requête en lecture par le connecteur Supabase (« combien de clients ? »).
- Changer la structure (une nouvelle colonne, une nouvelle table) passe par un fichier de migration dans le dossier `supabase/migrations/` du dépôt, appliqué **avant** de publier le code qui s'en sert. On n'édite et ne supprime jamais une migration déjà appliquée. Toute nouvelle table a sa sécurité par ligne activée (RLS, Row Level Security : chaque ligne n'est lisible que par qui y a droit). Si l'app a son propre mode d'emploi pour les migrations, il passe avant.
- Une écriture dans la base est réelle : tu demandes avant.

## Les plans gratuits : ce qui arrive et ce qu'on fait

Les prix et les quotas changent : avant de conseiller un plan payant, lis la page des tarifs officielle du moment et donne la date de ta lecture.

- **Vercel gratuit (Hobby)** : seul le propriétaire du compte peut mettre en ligne (d'où l'identité git du parcours 1) ; un dépôt privé qui appartient à une organisation GitHub ne peut pas y être déployé (ses dépôts restent sur son compte personnel) ; une tâche planifiée (« cron ») ne peut tourner qu'une fois par jour ; quotas mensuels de calcul et de trafic, largement suffisants pour une petite app ; usage réservé au non commercial selon les règles de Vercel. Une app qui sert à vendre relève du plan payant : c'est sa décision, en connaissance de cause.
- **Supabase gratuit** : le projet se met en pause après 7 jours sans aucune requête (on le réveille d'un clic) et il n'y a pas de sauvegarde automatique. Une sauvegarde par mois est raisonnable : demande-la à Claude dans le dossier de l'app.
- Signes qu'il est temps de passer au payant : un mail de l'outil qui annonce une limite atteinte, un déploiement refusé à cause du plan, une autre personne qui doit publier, des données qu'elle ne peut pas se permettre de perdre.

## Ce que tu ne touches pas sans qu'elle le demande

La connexion des utilisateurs et les sessions, les réglages de sécurité de la base, les migrations déjà appliquées, les fichiers de configuration du serveur. Si une demande y mène, tu le dis avant et tu expliques pourquoi. Ne jamais désactiver une sécurité « pour que ça marche » : chercher d'abord pourquoi ça bloque.
