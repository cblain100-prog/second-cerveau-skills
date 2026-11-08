# Le cockpit : plan, catégories, fiche, remise

Lu par `create-app` quand on crée le cockpit (étapes 4, 6 et 11). Table des activités : `references/activites.md`.

## Le plan du cockpit déjà décidé

Le plus souvent, le cockpit a déjà été pensé avec la personne qui l'accompagne, souvent dessiné en séance : c'est le « plan du cockpit ». Demande : « As-tu le plan de ton cockpit fait en séance, une maquette ou un résumé de ce qu'on a décidé ? Une photo (tableau, feuille, carnet), une capture, un texte, un PDF ou une fiche déjà écrite. Glisse-le ici ou dis-moi où il est. »

**Oui** : c'est ton point de départ. Lis-le (une photo ou une image se regarde : écrans, menu, catégories, ordre, disposition, mots employés, couleurs ; un `cockpit.fiche.json` déjà écrit sert directement). Traduis chaque écran dessiné en catégorie de la fiche : un écran de posts, de calendrier éditorial ou de veille, c'est Contenu ; une boîte de messages Instagram ou Facebook, c'est Messages privés ; ce qui n'existe pas encore se dit honnêtement à la proposition (étape 6 du skill) (exemple : une photothèque). Tires-en la fiche (catégories, menu, mots du métier), en complétant avec le contexte seulement ce qui manque (prénom, email, statut, charte). Ce que la maquette montre clairement gagne : les catégories du menu, la disposition (menu sur le côté et journée en cartes : Classique ; menu en haut et une colonne : Journal du jour ; menu sur le côté et journée serrée sur un écran : Pilotage), les mots du menu. Un nom, un prénom ou des couleurs de démonstration (« Démo fictive ») ne remplacent pas ceux du contexte ; en cas de doute ou de conflit, une seule question. Lis quand même le contexte (étape 4 du skill) pour ce qui manque, puis passe aux questions (étape 5) : ne repose que les questions auxquelles ni le plan ni le contexte ne répondent.

**Non** : lecture du contexte (étape 4 du skill), puis quelques questions ciblées, une par une, en t'appuyant sur ce que dit déjà le contexte (ne repose pas ce qui y est) :
1. « Quand tu ouvres ton cockpit le matin, qu'est-ce que tu veux voir en premier ? »
2. « Qu'est-ce que tu vends, et comment tu factures (devis puis facture, acompte, abonnement) ? »
3. « Qui sont tes clients, et comment ils arrivent ? »
4. « Tu travailles seul ou en équipe ? »
5. « Qu'est-ce que tu utilises déjà et veux garder (agenda, Stripe, Notion, Excel) ? »
6. « Tu publies sur les réseaux (lesquels), et des clients t'écrivent-ils en message privé sur Instagram ou Facebook ? »

## Proposer le cockpit, puis écrire la fiche

Ouvre `references/activites.md`. Pars de la ligne de l'activité (ou la plus proche), ajustée par la maquette, le contexte et ses réponses. Présente simplement :

- **Les catégories** : chacune avec sa raison, ce qui est écarté et pourquoi, ce qui n'existe pas encore (dit honnêtement), et quand une catégorie en ajoute une autre (Devis a besoin de Clients et Factures).
- **La disposition**, une conseillée et les deux autres en une ligne : Classique (menu sur le côté, ta journée en cartes), Journal du jour (menu en haut, ta journée en une colonne), Pilotage (menu sur le côté, ta journée serrée sur un écran). Elle se change ensuite dans Réglages > Disposition.
- **Contenu et Messages privés**, si elle publie sur les réseaux ou reçoit des demandes en message privé (quand les proposer, ce qu'il lui faut : `references/activites.md`, section « Contenu et Messages privés »). Dis-lui ce qu'il faudra brancher ensuite (comptes Instagram et Facebook professionnels reliés à sa page, Zernio pour programmer, une application Meta pour les messages privés) : rien de tout ça ne se fait pendant la création.
- **Les mots de son métier** dans le menu (« Missions » au lieu de « Projets »).
- **Seul ou en équipe**, et la facturation : statut, TVA, acompte, type de clients, objectif mensuel (sinon 5 000 €, inscrit dans la fiche ; pour le changer ensuite, elle le demande à Claude Code).
- **La charte** : couleurs ; polices (liste fermée : titres `source-serif`, `big-shoulders`, `fraunces`, `dm-serif-display`, `playfair-display`, `space-grotesk`, `syne`, `inter-tight` ; texte `instrument-sans`, `inter`, `dm-sans`, `manrope`, `ibm-plex-sans`, `source-sans-3`, `work-sans`, `nunito-sans` ; la plus proche de la sienne, dis-le) ; logo PNG de 512 px et 200 Ko au plus (sinon `sips -Z 512 logo.png --out logo-512.png`). Une couleur trop claire pour du texte sera assombrie : préviens-la.

Quand elle valide, écris `"$CODE/cockpit.fiche.json"` (jamais dans le contexte ; ignoré par git). Format : `cockpit.fiche.schema.json` du code ; modèle :

```json
{
  "version": 1,
  "marque": "Studio Lumen",
  "prenom": "Nora",
  "fonction": "Directrice",
  "email": "adresse donnée par la personne",
  "activite": "agence",
  "modules": ["crm", "propositions", "facturation", "finance", "livraison", "plateforme-client"],
  "disposition": "pilotage",
  "libelles": { "livraison": "Projets clients" },
  "couleurs": { "accent": "#1D4ED8", "secondaire": "#F2B705" },
  "polices": { "titres": "syne", "texte": "manrope" },
  "logo": "/chemin/absolu/vers/logo.png",
  "equipe": "equipe",
  "region": "eu-west-3",
  "facturation": { "statut": "societe", "tva": true, "clients": "professionnels", "acomptePct": 40 }
}
```

Facultatifs : `fonction`, `libelles`, `couleurs`, `polices`, `logo`, `region` (Paris par défaut), `nom` (nom technique), `facturation`, `comptes`. Catégories possibles dans `modules` : `crm`, `propositions`, `facturation`, `finance`, `livraison`, `plateforme-client`, `contenu`, `setting`. Un cockpit centré contenu : voir l'exemple de la ligne `reseaux` dans `references/activites.md`.

## La remise du cockpit

En peu de lignes :

1. **L'adresse du cockpit** (affichée à la fin de la création).
2. **Les deux secrets de la base à ranger** : `open -e "$CODE/.creer/cles-a-ranger.txt"` (mot de passe de la base, clé de secours du coffre). Elle les range dans son gestionnaire de mots de passe, puis supprime ce fichier-là.
3. **Ses trois clés** : le `.env` reste dans le dossier du code (hors Google Drive, ignoré par git) et sert à Claude Code pour faire évoluer le cockpit, les mises à jour et le domaine. On ne le partage jamais.
4. **La suite de la mise en route**, dans le cockpit : ramener ses clients (import depuis Notion, HubSpot, Pipedrive, Excel ou Google Sheets, Airtable) ; brancher ses outils dans Réglages > Clés et jeton (Stripe, Google Agenda ou Outlook, banque, et les outils à clé : Airtable, Apify, OpenAI, Anthropic, Google). SIRET et IBAN se saisissent dans Réglages > Émetteur, jamais ailleurs. Toute clé d'outil se colle dans le cockpit (elle y est chiffrée et ne se réaffiche jamais), jamais ici ni dans le `.env`. À lui dire en une phrase : « Le cockpit travaille seul, jour et nuit : il a ses clés, rangées chiffrées dans ta base. Claude travaille avec toi : il a ses connecteurs. »
5. **Brancher Claude au cockpit** : dans l'application Claude, Customize, Connectors, Add custom connector, l'adresse `https://<adresse du cockpit>/api/mcp`, puis se connecter avec son compte du cockpit. Dans Claude Code : `claude mcp add --transport http --scope user cockpit https://<adresse du cockpit>/api/mcp`. Le pas à pas est aussi dans Réglages > Ton moteur IA. Avec Contenu, c'est indispensable : c'est par ce connecteur (le lien entre Claude et le cockpit) que Claude lit les règles et range ses brouillons.
6. **Si elle a Contenu**, dans cet ordre :
   - Réglages > Contenu, en premier : ton, mots interdits, stratégie et personas, une consigne par format, charte de contenu, hashtags, appels à l'action, créneaux de publication, sources de veille. Claude écrit à partir de ces règles : vides, ses brouillons seront génériques. Propose de lui préparer le texte de chaque section à partir de son contexte (étape 4 du skill), qu'elle colle et ajuste elle-même.
   - Ton jeton Claude (Réglages > Clés et jeton), en option : pour que les boutons et les automatisations qui réfléchissent utilisent son abonnement Claude. Elle tape `claude setup-token`, valide, colle le jeton, clique Tester. Sans jeton, ces automatisations attendent.
   - Zernio (Réglages > Clés et jeton), si elle veut programmer : posts texte Facebook et LinkedIn pour l'instant ; Instagram se publie encore à la main.
7. **Si elle a Messages privés** : brancher son application Meta dans Réglages > Clés et jeton, carte « Instagram et Messenger » (la carte donne les étapes et l'adresse à recopier chez Meta). Puis ses messages types et son rythme de relance dans Réglages > Messages privés.
8. **Ce qui reste à regarder** (lignes « À regarder » : plan à passer en Pro, Vercel à relier au dépôt GitHub : Vercel, le projet, Settings, Git, Connect Git Repository).

Note le cockpit dans le contexte, sans aucun secret : `1 Terrains/<terrain business>/Apps/cockpit.md` (crée `Apps/` s'il manque), avec un frontmatter `date` et `code:` (le chemin réel de `$CODE`), l'adresse, le dépôt GitHub, les projets Vercel et Supabase, la version du code (`modele/VERSION` du skill), et comment le modifier (`references/creation.md`, « Faire évoluer son app »).

