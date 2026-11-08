# Les clés de création : d'abord ce que l'installation a branché

Lu par `create-app` (étape 3). Valable pour le cockpit comme pour toute autre app : c'est avec ces clés que Claude crée le dépôt, la base et le site dans les comptes de la personne, puis fait évoluer l'app. `CODE` = le dossier du code de l'app.

## D'abord : ce que l'installation a déjà branché

Le skill `installer-mes-outils` a souvent déjà connecté GitHub (`gh`), Vercel (`vercel login`) et rangé un jeton Supabase dans `~/.supabase-jeton`. Ne redemande rien de ce qui marche déjà.

1. Crée le fichier des clés, vide, **sans l'ouvrir** (commande ci-dessous, sans `open -e`).
2. Si `~/.supabase-jeton` existe, recopie-le dans `.env` sans jamais l'afficher :
   ```
   cd "$CODE" && T="$(tr -d '[:space:]' < ~/.supabase-jeton)"; case "$T" in sbp_*) ;; *) echo "format inattendu"; exit 1;; esac
   T="$T" python3 -I -c 'import os,re;p=".env";s=open(p).read();open(p,"w").write(re.sub(r"(?m)^SUPABASE_ACCESS_TOKEN=.*$",lambda m:"SUPABASE_ACCESS_TOKEN="+os.environ["T"],s,count=1))'; chmod 600 .env; unset T
   ```
   « Format inattendu » : ne recopie rien, la clé Supabase se guide plus bas comme les autres.
3. Lance la vérification, qui ne crée rien : `cd "$CODE" && npm run creer -- --verifier`.
   - GitHub et Vercel affichés « connecté » (connexions `gh` et `vercel`) : ne demande pas leurs clés. Dis-lui en une ligne : « Tes connexions GitHub et Vercel faites à l'installation servent ici ; une clé sans expiration ne s'ajoutera que si une connexion expire un jour. »
   - Supabase : couvert par le jeton recopié ou par sa connexion. Sans `~/.supabase-jeton` ni connexion : guide la clé Supabase comme ci-dessous.
4. **Ne guide une clé que si la vérification la réclame encore.** Alors seulement, ouvre le fichier (`open -e "$CODE/.env"`) et suis la section de cette clé plus bas.
5. « Plusieurs équipes Vercel » ou « plusieurs organisations Supabase » : la liste est affichée. Demande-lui laquelle, puis écris toi-même `VERCEL_EQUIPE=` ou `SUPABASE_ORGANISATION=` dans `.env` (ce ne sont pas des secrets, un identifiant d'équipe ou d'organisation). Elle n'ouvre pas le fichier pour ça. Même méthode que pour le jeton, sans rien afficher : `V="<identifiant>" python3 -I -c 'import os,re;p=".env";s=open(p).read();open(p,"w").write(re.sub(r"(?m)^VERCEL_EQUIPE=.*$",lambda m:"VERCEL_EQUIPE="+os.environ["V"],s,count=1))'` (ou `SUPABASE_ORGANISATION`). Relance la vérification.

## Le fichier des clés

```
cd "$CODE" && test -e .env || cat > .env <<'FIN'
# Clés de ton app. Colle chaque clé juste après le signe =, sans espace ni guillemets.
# Ce fichier reste dans ce dossier, sur ton ordinateur : jamais envoyé sur GitHub, jamais partagé, jamais collé dans une conversation.
# Claude Code s'en sert pour créer ton app, puis pour la faire évoluer.

# Jeton Vercel (vercel.com/account/tokens), commence par vcp_
VERCEL_TOKEN=
# Jeton d'accès Supabase (supabase.com/dashboard/account/tokens), commence par sbp_
SUPABASE_ACCESS_TOKEN=
# Jeton GitHub à accès précis (github.com/settings/personal-access-tokens), commence par github_pat_
GITHUB_TOKEN=

# Seulement si la vérification le demande : ton équipe Vercel (son identifiant) et ton organisation Supabase
VERCEL_EQUIPE=
SUPABASE_ORGANISATION=
FIN
chmod 600 .env
```

## Seulement les clés que la vérification réclame

Ouvre le fichier pour elle (`open -e "$CODE/.env"`) et dis-lui pourquoi, en une phrase : « Cette clé permet à Claude de créer ton app dans tes comptes, puis de la faire évoluer au fil du temps : elle reste dans ce fichier, sur ton ordinateur, sans date d'expiration. »

Puis guide chaque clé manquante, une par une, en attendant « c'est fait » après chacune. À chaque fois : « Copie la clé, colle-la dans le fichier ouvert juste après le signe =, enregistre (Cmd + S). »

**Clé Vercel** (source : vercel.com/docs/accounts/access-tokens, mise à jour le 2026-09-08 ; l'option « No Expiration » du menu est décrite par les guides d'intégration de Vercel, Cakewalk et Oneleet, consultés le 2026-10-18)

1. Ouvre https://vercel.com/account/tokens (connecté à ton compte Vercel).
2. Nom : le nom de l'app (`cockpit` pour le cockpit).
3. Scope : choisis ton équipe (le nom de ton compte), puis **All Projects**. Pas « Full Account » : la clé reste limitée à cette équipe.
4. Expiration : **No Expiration**. Clique **Create**.
5. Copie la clé (elle commence par `vcp_`, Vercel ne la montre qu'une fois), colle-la après `VERCEL_TOKEN=`.

Pendant qu'elle est sur Vercel : le plan Pro est conseillé, environ 20 $ par mois au 2026-10-17 (Settings, Billing). Le plan Hobby est réservé à un usage non commercial et ne synchronise ses connexions qu'une fois par jour. L'app se crée quand même sans.

**Clé Supabase** (sources : supabase.com/docs/guides/platform/personal-access-tokens, consultée le 2026-10-18 ; changelog Supabase du 2025-08-27 « Personal Access Tokens: Expiration & Usage Tracking » : expiration prédéfinie, date libre jusqu'à un an, ou jamais ; jetons à permissions choisies depuis le 2026-10-06)

1. Ouvre https://supabase.com/dashboard/account/tokens et génère un nouveau jeton, nommé du nom de l'app.
2. Accès : ton organisation (tous ses projets), pas tout le compte.
3. Permissions, exactement celles-ci (noms de l'écran Supabase) :
   - Organizations : Read ; Projects (account-wide) : Read
   - Organization Projects : Read-write (pour créer le projet)
   - Project Settings : Read-write ; Database : Read-write ; Auth Config : Read-write
   - API Keys : Read ; API Key Secrets : Read
   - Database Config, SSL Enforcement, Network Restrictions, Data API Config, Realtime Config, Storage Config, Add-ons : Read (relecture des réglages)
4. Expiration : **Never** (jamais). Crée le jeton.
5. Copie-le (il commence par `sbp_`), colle-le après `SUPABASE_ACCESS_TOKEN=`.

Si l'écran ne propose pas ces permissions (Supabase change souvent cet écran) : un jeton avec l'accès complet, toujours sans expiration. Le jeton doit couvrir **l'organisation entière** : un jeton limité à un seul projet fait dire à la vérification « aucune organisation » (vécu le 2026-10-18) ; il suffit de le refaire. Pendant qu'elle est sur Supabase : le plan Pro est conseillé, environ 25 $ par mois au 2026-10-17 (Organization settings, Billing) : sauvegardes chaque jour, base jamais mise en pause, sessions limitées à une heure. Sans lui, la base se met en pause après une semaine sans visite.

**Clé GitHub : jeton à accès précis (« fine-grained »)** (sources : docs.github.com « Managing your personal access tokens » et « Permissions required for fine-grained personal access tokens », consultées le 2026-10-18)

Elle doit seulement créer un dépôt privé dans son compte et y envoyer le code, puis les changements suivants. Le type le plus restreint qui le fait sans expiration : un jeton à accès précis sur ses dépôts, avec deux permissions, Administration (créer le dépôt : `POST /user/repos` la demande) et Contents (envoyer le code), en lecture et écriture. Metadata en lecture s'ajoute toute seule. GitHub accepte une durée infinie (« Infinite lifetimes are allowed »).

1. Ouvre https://github.com/settings/personal-access-tokens/new?name=cockpit&description=Cockpit%20%3A%20son%20d%C3%A9p%C3%B4t%20priv%C3%A9&expires_in=none&administration=write&contents=write (connecté à ton compte GitHub ; GitHub peut redemander ton mot de passe). C'est Settings, Developer settings, Personal access tokens, Fine-grained tokens, Generate new token, pré-rempli.
2. Vérifie : nom `cockpit` (le lien le pré-remplit ; mets le nom de l'app si ce n'est pas le cockpit), Expiration **No expiration**, Resource owner : ton compte.
3. Repository access : **All repositories** (le dépôt n'existe pas encore : une clé limitée à des dépôts choisis ne pourrait pas l'atteindre).
4. Permissions : Administration **Read and write**, Contents **Read and write** (le lien les met déjà), rien d'autre.
5. Clique **Generate token**, copie-le (il commence par `github_pat_`, GitHub ne le montre qu'une fois), colle-le après `GITHUB_TOKEN=`.

Quand les clés réclamées sont collées : « Enregistre et ferme le fichier, puis dis-moi c'est fait. » Tu ne relis jamais le fichier : c'est le code qui vérifie, une fois `npm ci` terminé.

```
cd "$CODE" && npm run creer -- --verifier
```

Il vérifie les outils, les clés ou connexions, l'équipe Vercel et l'organisation Supabase, et ne crée rien. Selon sa réponse :
- Une clé refusée ou mal collée : elle la recrée et la recolle, puis tu relances.
- « Plusieurs équipes » ou « plusieurs organisations » : comme au point 5 du début, tu demandes laquelle et tu l'écris toi-même dans `.env`, puis tu relances.
- « Tout est prêt » : retour à l'étape 4 du skill.

