# Les automatisations de l'app

Pour le cockpit comme pour une autre app.

## Ce que tu lui dis (et rien d'autre)

- « Tes automatisations vivent dans ton app. Tu les crées en parlant à Claude Code : "quand un appel se termine, fais-moi le résumé". »
- « Tu les vois dans la page Automatisations : un interrupteur pour allumer ou éteindre, le dernier passage, l'erreur en clair si ça rate. »
- « Elles tournent toutes seules, ordinateur fermé. »
- « Si elle doit réfléchir, elle utilise ton abonnement Claude, avec ton jeton Claude : une option à brancher plus tard, dans Réglages, Clés et jeton. »

Jamais les mots webhook, Vercel, Sandbox, cron ou route dans ce que tu lui dis. Si elle demande « où ça tourne » : « en ligne, dans ton app, comme le reste ».

## Pendant la création : toujours posée

La page Automatisations fait partie de chaque app, cockpit ou autre, sans poser la question. Elle est vide au départ, avec une phrase : « Tes automatisations apparaîtront ici. Pour en créer une, dis à Claude Code ce qui doit se faire tout seul. » Si elle cite déjà des choses qui devraient se faire seules pendant les questions, note-les dans la fiche, section Décisions, comme automatisations à créer ensuite, une par une.

## Créer une automatisation, ensuite

Quand elle dit « crée une automatisation qui… » dans le dossier du code :

1. **Le déclencheur** : un événement d'un outil (paiement, réservation, appel terminé, formulaire) ou une heure fixe. Un outil sans clé dans Réglages, Clés et jeton : elle la colle d'abord.
2. **Le cas** (tableau de la note) : rien à réfléchir, la clé de l'outil suffit ; réfléchir dans un outil interne, le jeton Claude ; réfléchir dans un outil utilisé par ses clients, une clé API Claude, à lui dire avant de la créer (elle est payée à l'usage).
3. **Le code** : tout dans l'app, en ligne. Un événement arrive sur une route qui vérifie la signature, note l'événement pour ne jamais le traiter deux fois, répond tout de suite, puis lance le travail. Si Claude doit réfléchir, l'app lance Claude dans une Vercel Sandbox avec le jeton, sans attendre : la Sandbox renvoie elle-même le résultat (jusqu'à 45 minutes). Sans jeton, la tâche attend son Mac.
4. **La page Automatisations** : l'automatisation y apparaît avec son interrupteur, son dernier passage et son erreur lisible. Chaque passage s'écrit dans le journal des passages.
5. **Elle apparaît dans la page, sinon ce n'est pas fini** : interrupteur, dernier passage avec l'heure (« Réussi · il y a 12 min », « Jamais lancée »), et sa ligne dans l'historique des derniers passages. Une tâche planifiée Claude ou un programme du Mac doivent y remonter aussi.
6. **Le déclenchement en clair** sur sa ligne : « Toutes les 30 min », « Chaque jour à 6 h », « À chaque appel terminé », « Par API », « Au clic sur un bouton ».
7. **Le test** : un vrai événement (un paiement de test, un faux formulaire), puis tu lui montres la ligne verte sur la page Automatisations.

## État du modèle

Depuis la version d8c0e38 du modèle (2026-10-28), le cockpit livré a tout : l'onglet Clés et jeton (jeton Claude en option, clés d'outils), l'onglet Automatisations (interrupteur, déclenchement, dernier passage, historique, section Boutons), le lancement de Claude dans une Vercel Sandbox et l'analyse d'appel Fathom (module appels-vente). Pour une autre app bâtie sur le socle, vérifie que ces écrans sont bien là ; sinon, ajoute-les avant la première automatisation. Sans module worker (le cas de tous les clients), il n'y a pas de relais par le Mac : sans jeton, une automatisation qui réfléchit attend le jeton. Le projet Vercel doit avoir OIDC actif (réglage par défaut).

## Les boutons qui déclenchent quelque chose

Cockpit ou app classique, même règle : chaque bouton qui lance quelque chose (Claude avec un skill ou un prompt, un script, l'appel à un outil) s'inscrit dans le registre des boutons de l'app, avec son nom, sa page et ce qu'il déclenche. Il apparaît dans la section « Boutons » de la page Automatisations, avec son dernier clic et son résultat ; le prompt se lit en dépliant la ligne. Quand tu ajoutes un bouton, tu ajoutes sa ligne au registre dans la même modification, sinon ce n'est pas fini.
