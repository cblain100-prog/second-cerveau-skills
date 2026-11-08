# Table des activités du cockpit

Copie de la table de l'installeur (engine/src/activites.ts, 2026-10-14), plus la ligne `reseaux` ajoutée le 2026-10-26 (en fin de fichier), pour proposer un cockpit à la personne. C'est une référence, pas une règle : pour un cas mixte (un coach qui vend aussi une formation, un DJ qui vend des produits), adapte les catégories et les mots à ce que dit son contexte.

Rappels pour la fiche :

- Catégories (`modules`) : `crm` Clients, `propositions` Devis, `facturation` Factures, `finance` Finances, `livraison` Projets, `plateforme-client` Espace client, `contenu` Contenu, `setting` Messages privés.
- Dépendances ajoutées d'office par `npm run creer` : Devis a besoin de Clients et Factures, Factures a besoin de Clients, Finances a besoin de Factures, Projets a besoin de Clients, Messages privés a besoin de Clients. Contenu n'a besoin de rien (il se relie à Clients s'il est là). Dis-le à la personne quand ça arrive.
- Libellés (`libelles`) : seulement les mots qui diffèrent de la base (Clients, Devis, Projets), 40 caractères au plus, sans tiret long. Clés possibles : `crm`, `propositions`, `facturation`, `finance`, `livraison`, `plateforme-client`, et les titres d'espace `sales` (Ventes), `admin` (Administratif), `finances`, `clients` (Espace client). Contenu et Messages privés gardent leur nom : pas de clé pour eux.
- Dispositions : `classique` (menu sur le côté, la journée en cartes), `journal` (Journal du jour : menu en haut, la journée en une colonne), `pilotage` (menu sur le côté, la journée serrée sur un écran). Repère de l'installeur : Pilotage pour un cockpit tourné vente ou projets, Journal du jour quand l'espace client compte le plus, Classique pour les finances ou un cockpit complet. La personne change d'avis quand elle veut dans Réglages > Disposition.

## Contenu et Messages privés : pour toutes les activités

Ces deux catégories ne dépendent pas du métier mais de la façon dont la personne trouve ses clients. Propose-les à toute ligne de la table quand c'est le cas.

**Contenu** (`contenu`) : le module de contenu du cockpit. Elle range la matière (notes, avis clients, questions reçues, résumés d'appels), fait une veille du jour, transforme un sujet en contenus par format (post Instagram, carrousel, story, réel, post Facebook ou LinkedIn, mail), les montre en tableau et en calendrier, de l'idée à la publication. Claude écrit les brouillons, la personne relit, valide et publie : rien ne part sans son clic.

- Quand la proposer : elle publie (ou veut publier) sur les réseaux, ou c'est une petite entreprise qui veut un contenu régulier sans y passer ses soirées.
- Ce qu'il lui faut : des comptes Instagram et Facebook professionnels, reliés à sa page Facebook ; un abonnement Claude (c'est lui qui écrit). Pour programmer les publications, un compte Zernio (un outil qui publie à l'heure choisie) : pour l'instant il programme les posts texte Facebook et LinkedIn, un post Instagram (avec image) se publie encore à la main.
- Pas encore dans le cockpit (le dire honnêtement) : photothèque, gabarits de visuels (stories identiques où seule la photo change), publication Instagram avec image, statistiques par réseau.

**Messages privés** (`setting`, dans l'espace Ventes) : la boîte de réception des messages privés Instagram et Messenger, reliée aux fiches clients, avec les relances du jour et des messages types. Claude prépare les réponses, la personne les envoie d'un clic (Meta n'autorise une réponse depuis un outil que dans les 24 heures qui suivent le dernier message reçu ; après, on copie le message et on l'envoie depuis l'application).

- Quand la proposer : des clients lui écrivent en message privé sur Instagram ou Facebook pour se renseigner ou réserver.
- Ce qu'il lui faut : les mêmes comptes professionnels, plus une application Meta à elle (un accès que Meta donne aux développeurs, créé sur developers.facebook.com). Elle se branche après la création, dans Réglages > Clés et jeton, jamais pendant.
- Ajoute Clients d'office. Ses réglages (Réglages > Messages privés) sont réservés à l'admin.

## coach : Coach

- Exemples : coach business, coach de vie, coach sportif, mentor.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Espace client (`plateforme-client`).
- Écartées : Projets (Tes séances sont ton suivi : pas besoin de tâches ni de temps passé).
- Pas encore dans le cockpit (le dire honnêtement) : Prise de rendez-vous en ligne.
- Mots du métier : client / clients, accompagnement / accompagnements, séance, proposition / propositions. Vente : Contact > Appel découverte > Proposition > Inscrit. Projet : Séance découverte > En cours > Bilan > Terminé.
- Libellés proposés pour la fiche : `{"propositions":"Propositions","livraison":"Accompagnements"}`.

## consultant : Consultant ou expert

- Exemples : conseil, expertise, avocat, expert-comptable, architecte, bureau d’études.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`).
- Écartées : Espace client (Tes livrables partent par email : un espace client n’ajoute rien pour l’instant).
- Pas encore dans le cockpit (le dire honnêtement) : Suivi des heures facturables par mission (En partie dans Projets (temps passé), pas encore relié aux factures).
- Mots du métier : client / clients, mission / missions, rendez-vous, proposition / propositions. Vente : Premier contact > Rendez-vous > Proposition > Signé. Projet : Cadrage > En cours > Restitution > Terminée.
- Libellés proposés pour la fiche : `{"propositions":"Propositions","livraison":"Missions"}`.

## agence : Agence ou studio

- Exemples : agence web, marketing, communication, studio créatif.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`), Espace client (`plateforme-client`).
- Pas encore dans le cockpit (le dire honnêtement) : Planning de charge de l’équipe.
- Mots du métier : client / clients, projet / projets, point projet, proposition / propositions. Vente : Lead > Brief > Proposition > Signé. Projet : Brief > Production > Validation client > Livré.
- Libellés proposés pour la fiche : `{"propositions":"Propositions"}`.

## freelance-creatif : Freelance créatif

- Exemples : graphiste, designer, développeur, rédacteur, monteur.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`), Espace client (`plateforme-client`).
- Mots du métier : client / clients, projet / projets, appel, devis. Vente : Demande > Appel > Devis envoyé > Signé. Projet : Brief > Création > Retours > Livré.
- Libellés proposés pour la fiche : aucun (les mots de base conviennent).

## photo-video : Photographe ou vidéaste

- Exemples : photographe de mariage, vidéaste, studio photo, drone.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`), Espace client (`plateforme-client`).
- Pas encore dans le cockpit (le dire honnêtement) : Galerie photo avec sélection par le client (En partie dans l’espace client (documents), pas encore de galerie).
- Mots du métier : client / clients, reportage / reportages, shooting, devis. Vente : Demande > Appel > Devis envoyé > Date réservée. Projet : Réservé > Shooting > Retouches > Livré.
- Libellés proposés pour la fiche : `{"livraison":"Reportages"}`.
- Vidéaste et monteur (cas vécu) : vente en Formulaire > R1 > R2 avec la proposition > Signé (caler le R2 avant de raccrocher le R1) ; projet en Brief > Tournage et montage > Retours client > Livré ; seul, donc ni tickets ni temps passé, le brief dans la fiche projet ; ajouter Appels de vente (Fathom) après la création. Pas encore dans le modèle (le dire honnêtement) : la Revue vidéo à la Frame (lien privé, commentaires au timecode, validation, fichiers sur son Google Drive), construite dans le cockpit de Paul, à reprendre de son code ; le tri des rushs depuis la carte SD.

## artisan : Artisan ou BTP

- Exemples : plombier, électricien, menuisier, peintre, rénovation.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`).
- Écartées : Espace client (Tes clients suivent le chantier sur place, avec toi).
- Pas encore dans le cockpit (le dire honnêtement) : Achats de matériaux et stock.
- Mots du métier : client / clients, chantier / chantiers, visite de chantier, devis travaux. Vente : Demande > Visite > Devis travaux > Signé. Projet : Devis signé > Chantier en cours > Réception > Terminé.
- Libellés proposés pour la fiche : `{"propositions":"Devis travaux","livraison":"Chantiers"}`.

## ecommerce : E-commerce

- Exemples : boutique en ligne, marque de produits, Shopify, Etsy.
- Catégories conseillées : Factures (`facturation`), Finances (`finance`).
- Écartées : Clients (Tes clients achètent sur ta boutique, qui garde déjà leurs fiches) ; Devis (Tes prix sont affichés : pas de devis à négocier) ; Projets (Pas de projets à piloter : tu expédies des commandes) ; Espace client (Tes clients achètent en ligne : pas besoin d’un espace à eux).
- Pas encore dans le cockpit (le dire honnêtement) : Catalogue produits et stock ; Suivi des commandes et des expéditions (Pas encore dans le cockpit : il reste dans ta boutique).
- Mots du métier : client / clients, commande / commandes, appel fournisseur, devis pro. Vente : Panier > Commande > Payée > Fidèle. Projet : À préparer > Expédiée > Livrée > Retour.
- Libellés proposés pour la fiche : `{"propositions":"Devis pro","livraison":"Commandes"}`.

## commerce-local : Commerce local ou restaurant

- Exemples : restaurant, café, boutique, salon de coiffure, institut.
- Catégories conseillées : Factures (`facturation`), Finances (`finance`).
- Écartées : Clients (Tes clients passent la porte : pas de fiches à suivre une par une) ; Devis (Tes prix sont affichés : pas de devis, sauf pour un événement) ; Projets (Pas de projets à piloter au quotidien) ; Espace client (Tes clients n’ont pas besoin d’un espace à eux).
- Pas encore dans le cockpit (le dire honnêtement) : Caisse et réservations ; Stocks et commandes fournisseurs.
- Mots du métier : client / clients, prestation / prestations, réservation, devis. Vente : Demande > Réservation > Venue > Fidèle. Projet : Réservée > En cours > Terminée > Facturée.
- Libellés proposés pour la fiche : `{"livraison":"Prestations"}`.

## evenementiel : Événementiel

- Exemples : DJ, traiteur, organisateur d’événements, wedding planner, artiste, musicien.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`).
- Écartées : Espace client (Tes organisateurs échangent avec toi en direct : pas besoin d’un espace à eux).
- Pas encore dans le cockpit (le dire honnêtement) : Calendrier de disponibilités partagé.
- Mots du métier : organisateur / organisateurs, date / dates, rendez-vous de préparation, devis de prestation. Vente : Demande > Appel > Devis envoyé > Date réservée. Projet : Date posée > Préparation > Jour J > Soldée.
- Libellés proposés pour la fiche : `{"crm":"Organisateurs","propositions":"Devis de prestation","livraison":"Dates"}`.

## formateur : Formateur ou infopreneur

- Exemples : formation en ligne, organisme de formation, programme, cohorte.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Espace client (`plateforme-client`).
- Écartées : Projets (Tes programmes suivent un calendrier, pas des tâches à piloter).
- Pas encore dans le cockpit (le dire honnêtement) : Paiement en ligne et tunnel de vente.
- Mots du métier : apprenant / apprenants, programme / programmes, session, devis de formation. Vente : Intéressé > Appel > Devis envoyé > Inscrit. Projet : Inscrit > En formation > Évaluation > Certifié.
- Libellés proposés pour la fiche : `{"crm":"Apprenants","propositions":"Devis de formation","livraison":"Programmes"}`.

## createur-contenu : Créateur de contenu

- Exemples : YouTubeur, influenceur, podcasteur, newsletter.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`), Contenu (`contenu`).
- Écartées : Espace client (Tes marques partenaires n’ont pas besoin d’un espace à elles).
- Pas encore dans le cockpit (le dire honnêtement) : Statistiques des réseaux (le calendrier éditorial est dans Contenu).
- Mots du métier : marque / marques, partenariat / partenariats, appel marque, proposition de partenariat / propositions de partenariat. Vente : Prise de contact > Brief > Proposition > Signé. Projet : Brief reçu > Tournage > Validation > Publié.
- Libellés proposés pour la fiche : `{"crm":"Marques","propositions":"Propositions de partenariat","livraison":"Partenariats"}`.

## saas : Logiciel ou SaaS

- Exemples : logiciel en ligne, application, plateforme par abonnement.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`).
- Écartées : Projets (Ton produit se livre tout seul : pas de projets client à piloter) ; Espace client (Tes clients ont déjà ton logiciel).
- Pas encore dans le cockpit (le dire honnêtement) : Suivi des abonnements et du churn.
- Mots du métier : client / clients, déploiement / déploiements, démo, devis. Vente : Inscrit > Démo > Essai > Abonné. Projet : Essai > Onboarding > Actif > Renouvellement.
- Libellés proposés pour la fiche : `{"livraison":"Déploiements"}`.

## sante : Santé ou thérapeute

- Exemples : kinésithérapeute, ostéopathe, psychologue, naturopathe, sophrologue.
- Catégories conseillées : Clients (`crm`), Factures (`facturation`), Finances (`finance`).
- Écartées : Devis (Pas de devis pour une séance : tes tarifs sont fixes) ; Projets (Tes séances sont ton suivi : pas de projets à piloter) ; Espace client (Des données de santé demandent un hébergement agréé : pas d’espace patient ici).
- Pas encore dans le cockpit (le dire honnêtement) : Prise de rendez-vous en ligne ; Dossier patient (Pas dans le cockpit : il demande un hébergement de données de santé agréé).
- Mots du métier : patient / patients, suivi / suivis, séance, devis. Vente : Demande > Première séance > Suivi > Fidèle. Projet : Première séance > Suivi en cours > Bilan > Terminé.
- Libellés proposés pour la fiche : `{"crm":"Patients","livraison":"Suivis"}`.

## immobilier : Immobilier

- Exemples : agent immobilier, mandataire, gestion locative, chasseur.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`).
- Écartées : Espace client (Tes vendeurs et acquéreurs échangent avec toi en direct).
- Pas encore dans le cockpit (le dire honnêtement) : Fiches des biens et diffusion des annonces.
- Mots du métier : client / clients, mandat / mandats, visite, proposition d’honoraires / propositions d’honoraires. Vente : Contact > Estimation > Mandat > Compromis. Projet : Estimation > Mandat signé > Offre reçue > Vendu.
- Libellés proposés pour la fiche : `{"propositions":"Propositions d’honoraires","livraison":"Mandats"}`.

## association : Association

- Exemples : association, club, fédération, collectif.
- Catégories conseillées : Clients (`crm`), Factures (`facturation`), Finances (`finance`), Projets (`livraison`).
- Écartées : Devis (Pas de devis à négocier, sauf pour un partenariat) ; Espace client (Tes adhérents n’ont pas besoin d’un espace à eux pour l’instant).
- Pas encore dans le cockpit (le dire honnêtement) : Cotisations et reçus fiscaux.
- Mots du métier : adhérent / adhérents, projet / projets, réunion, devis. Vente : Contact > Rencontre > Adhésion > Actif. Projet : Idée > En préparation > En cours > Bilan.
- Libellés proposés pour la fiche : `{"crm":"Adhérents"}`.

## autre : Autre activité

- Exemples : tout ce qui ne rentre pas ailleurs.
- Catégories conseillées : Clients (`crm`), Devis (`propositions`), Factures (`facturation`), Finances (`finance`).
- Écartées : Projets (Rien dans ton contexte ne parle de projets à piloter) ; Espace client (Rien dans ton contexte ne parle d’un espace pour tes clients).
- Mots du métier : client / clients, projet / projets, rendez-vous, devis. Vente : Contact > Échange > Devis > Client. Projet : À démarrer > En cours > En validation > Terminé.
- Libellés proposés pour la fiche : aucun (les mots de base conviennent).

## reseaux : Activité qui vit de ses réseaux (ajoutée le 2026-10-26, pas dans l'installeur)

- Exemples : créateur de séjours (jeûne, randonnée, yoga), retraites, stages et ateliers, gîte ou lieu d'accueil, petite marque qui vend par Instagram.
- Dans la fiche : `activite` vaut `autre` (la valeur `reseaux` n'existe pas dans le schéma ; elle note seulement la ligne qui a servi).
- Catégories conseillées : Contenu (`contenu`), Clients (`crm`). Messages privés (`setting`) si les demandes arrivent en message privé. Factures (`facturation`) et Finances (`finance`) seulement si elle veut facturer depuis le cockpit.
- Écartées : Devis (Tes prix sont affichés : on réserve, on ne négocie pas) ; Projets (Tes séjours suivent un calendrier, pas des tâches à piloter) ; Espace client (Pas utile pour démarrer ; il s'ajoute plus tard si tes participants ont des documents à recevoir).
- Pas encore dans le cockpit (le dire honnêtement) : réservation et paiement en ligne ; photothèque et gabarits de visuels ; publication Instagram avec image ; statistiques par réseau.
- Mots du métier : participant / participants, séjour / séjours. Vente : Demande > Échange > Réservé > Venu.
- Libellés proposés pour la fiche : `{"crm":"Participants"}`.
- Disposition conseillée : Classique (la journée en cartes : contenus à relire, relances du jour).
- Exemple de fiche (valeurs fictives, à remplacer par les siennes) :

```json
{
  "version": 1,
  "marque": "Maison Exemple",
  "prenom": "Léa",
  "email": "adresse donnée par la personne",
  "activite": "autre",
  "modules": ["contenu", "crm", "setting"],
  "disposition": "classique",
  "libelles": { "crm": "Participants" },
  "equipe": "equipe"
}
```
