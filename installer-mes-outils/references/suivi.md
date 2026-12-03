# Modèle du fichier de suivi

À recopier tel quel dans `~/Apps/installation.md` à la première séance (en remplaçant la date). Claude coche une case seulement après le contrôle de l'étape, et ajoute la date. Jamais de clé ni de mot de passe dans ce fichier. Aucune case ne demande d'ouvrir le Terminal.

```markdown
# Mon installation

Commencée le <date>. Pour reprendre : ouvre l'onglet Code en mode Local (« Cet ordinateur ») et dis « reprends mon installation ».

## Mon ordinateur (une fois par Mac)

- [ ] Mode Local (« Cet ordinateur ») vérifié
- [ ] Compte GitHub personnel (pseudo : ...), adresse mail vérifiée, double authentification activée, codes de récupération sauvegardés
- [ ] Comptes Vercel, Supabase (organisation : ...)
- [ ] Outils de développement d'Apple, avec git (fenêtre de macOS : Installer, Accepter)
- [ ] Node, par l'installateur officiel de nodejs.org (version LTS)
- [ ] Outil GitHub, par son installateur officiel
- [ ] Vercel et Supabase par npx, rien à installer (supabase 2.79 ou plus)
- [ ] Python 3 (seulement si une app en a besoin)
- [ ] Homebrew (seulement si une app le demande : laquelle ...)
- [ ] GitHub connecté (gh auth login --web --git-protocol https, puis gh auth setup-git)
- [ ] Identité git en adresse noreply
- [ ] Vercel connecté (adresse avec un code, validée dans le navigateur)
- [ ] Supabase connecté (npx --yes supabase login, ou connecteur, ou jeton dans ~/.supabase-jeton)
- [ ] Connecteurs Vercel et Supabase, visibles dans /mcp
- [ ] Application GitHub de Claude (seulement si elle travaille en mode Cloud), « All repositories », dépôts visibles
- [ ] Contrôle final : gh auth status, npx --yes vercel whoami, npx --yes supabase projects list

## Mes apps

### <nom de l'app>

- Dossier : ~/Apps/<app>
- Adresse locale : http://localhost:<port>
- Adresse en ligne : <adresse vercel.app ou domaine>
- [ ] Cloné
- [ ] Dépendances installées
- [ ] .env.local reconstitué, ignoré par git
- [ ] Page locale vue dans le navigateur
- [ ] Vercel relié au dépôt
- [ ] Première boucle complète : modifié, vu en local, publié, vu en ligne, annulé
- [ ] Je sais revenir en arrière (Instant Rollback, revert, puis Manage et Confirm sur Vercel)

## Notes

- <date> : <ce qui a bloqué et comment on l'a réglé>
```
