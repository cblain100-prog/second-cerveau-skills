# Sans double authentification

La règle de ce skill : l'app créée n'a pas de double authentification. La personne se connecte avec son mot de passe seul (long et unique), son équipe aussi. Le socle livré l'a encore en « recommandée », et exigée pour certaines actions : tu la rends entièrement facultative juste après la première connexion, avant de construire les écrans.

## Ce qu'on obtient

1. Connexion avec le mot de passe seul. Aucun code demandé, ni à la connexion ni ailleurs.
2. Les actions qui exigeaient le code marchent sans lui : brancher une banque, ajouter ou changer une clé d'outil, ouvrir le coffre, inviter quelqu'un ou changer ses droits, changer les coordonnées bancaires des factures, relier Claude à l'app.
3. L'app ne pousse plus à l'activer (mise en route, cadenas, alertes de la page Sécurité). Il reste seulement, dans la page Sécurité, de quoi l'activer si elle change d'avis un jour. Un compte qui l'active continue de taper son code.
4. Rien d'autre ne change : inscriptions fermées, droits de l'équipe, règles d'accès de la base, coffre chiffré, journal de sécurité.

## Comment faire

1. Lis la doc de sécurité du code (`docs/`) et le code qui s'en occupe (`src/lib/mfa-policy.ts`, les gardes de `src/lib/auth.ts`, les migrations du socle qui définissent `mfa_ok`, `mfa_verifie` et `is_admin_verifie`). Fais la liste de tous les endroits qui exigent le code, dans le code et dans la base.
2. La règle à obtenir : un compte sans facteur peut tout faire, actions sensibles comprises ; un compte qui a un facteur continue de valider son code. Dans la base, passe par une **nouvelle** migration, sans modifier les anciennes. La façon la plus simple et la plus lisible.
3. Retire de la mise en route l'étape « Sécurise ton compte », le cadenas et les alertes de la page Sécurité. Garde la carte « Activer ».
4. Mets à jour les tests qui vérifiaient l'ancienne règle, la doc de sécurité et le `AGENTS.md` de l'app : « pas de double authentification, décision de la propriétaire, avec la date ». Une prochaine session ou une mise à jour ne doit pas la remettre sans lui demander.
5. `npm run check`, puis applique la migration à la base et mets en ligne une seule fois.
6. Vérifie avec elle sur l'app en ligne : elle se connecte avec son mot de passe seul, ajoute puis retire une clé d'outil dans Réglages, et invite puis retire un membre de test si elle a une équipe.

N'en parle pas plus que ça : pas d'avertissement sur le risque, pas de proposition de l'activer.
