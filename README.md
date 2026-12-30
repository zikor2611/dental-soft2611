# Dental2611 1.2.0

[Dossier en quatre chapitres](docs/Dossier-Dental2611.md) · [36 critères](docs/Exigences.md) · [Cas d’utilisation et services en PDF](docs/uml/Dental2611-UML.pdf) · [Index UML et sources](docs/uml/README.md) · [Rapport d’intégration](docs/Integration.md) · [Résultats de recette](docs/Recette-1.2.md)

[Seconde revue UML et repères de soutenance](evaluation/Revue-UML.md)

## Présentation à deux

1. Zakariae El Azmi présente la [coordination des quatre sprints](evaluation/PowerPoint/01-Coordination.pptx).
2. Mehdi El Kriche présente [l’intégration](evaluation/PowerPoint/02-Integration.pptx) et le parcours commun.
3. Chacun explique son module à partir de son support, [Zakariae](evaluation/PowerPoint/03-Travail-individuel-Zakariae-El-Azmi.pptx) puis [Mehdi](evaluation/PowerPoint/04-Travail-individuel-Mehdi-El-Kriche.pptx). Le [guide des démonstrations](docs/Demonstrations.md) donne les commandes par module et les refus attendus.

Les sprints sont répartis à parts égales. Les taux de couverture technique sont distincts des contributions individuelles à justifier en séance.

## Application

Application de bureau pour un cabinet dentaire fictif. Le projet reprend et adapte le code Swing de DentalSoft Desktop. Il possède son propre projet Maven, ses scripts SQL et ses bases locales. Le dossier du projet web et l’ancienne installation du cabinet ne sont pas nécessaires.

## Démarrer sur Windows

1. Ouvrir le dossier décompressé **dental2611** et double-cliquer sur **Lancer-Dental2611.cmd**. Conserver la fenêtre de commande ouverte pendant la démonstration.
2. Attendre le démarrage de MySQL local. La première ouverture prépare deux bases et peut prendre une minute.
3. Choisir un compte de démonstration ci-dessous. Utiliser **Déconnexion** pour changer de rôle.

| Espace | Identifiant fictif | Mot de passe de démonstration |
|---|---|---|
| Secrétariat | amina.secretariat | Secretariat@2025 |
| Médecin | dr.amine | Medecin@2025 |
| Administration | admin.omar | Admin@2025 |

L’installation locale utilise le port **32611** sur 127.0.0.1. **Arreter-MySQL.cmd** arrête cette instance après fermeture du cabinet. Une nouvelle ouverture conserve les données. Les deux scripts refusent d’utiliser une autre instance sur ce port.

Sur un autre PC Windows, installer un **JDK 27** et **MySQL Server 8.0** avec son client. Définir JAVA_HOME sur le dossier du JDK et, si nécessaire, MYSQL_HOME sur celui de MySQL Server contenant bin. Le lanceur détecte également le JDK 27 local du poste de Zakariae. La distribution inclut le JAR compilé. Après modification des sources, exécuter `mvn package` depuis le dossier **dental2611** avec Maven 3.9 ou supérieur. Le point d’entrée est `ma.dentalPro.App`.

## Démonstration en salle

La première installation prépare une journée fictive, quatre rendez-vous, une facture de 850 MAD dont 300 MAD versés et une charge de 200 MAD. Sur ce poste, le jeu initial est daté du **15 décembre 2026**. Sélectionner cette journée dans le tableau de bord si la présentation a lieu plus tard.

1. **Secrétariat.** Rechercher un patient par nom ou téléphone. Avec **Patients par nom**, ouvrir un groupe d’homonymes et distinguer les fiches par leur numéro. Sélectionner une fiche et choisir **Prendre rendez-vous**. Une deuxième réservation qui chevauche le créneau doit être refusée. Dans **Agenda**, choisir la ligne puis **Enregistrer l’arrivée** (Alt+A). Vérifier le nom, le numéro et le créneau avant de confirmer. Un déplacement intervenu depuis la sélection impose de vérifier le nouvel horaire.
2. **Médecin.** Dans **File d’attente**, ouvrir la consultation pour son patient. Sélectionner **Voir la consultation** (Alt+V), puis **Enregistrer une intervention** (Alt+I). Le patient et la consultation sont fixés. Ajouter un acte global à 400 MAD et un soin localisé à 450 MAD. Pour le second, montrer le refus sans zone, puis indiquer la zone. Valider ou abandonner les brouillons avant la clôture. Montrer la consultation et les documents dans l’historique du patient.
3. **Secrétariat.** Dans **Consultations à facturer**, générer puis valider la facture. Sélectionner sa ligne et cliquer sur **Encaisser**. Vérifier le nom et le solde, verser 300 MAD et saisir une référence inédite. Après rechargement, **Tout régler** complète les 550 MAD. Utiliser une deuxième référence. La facture soldée bloque le bouton. Le scénario automatique tente aussi un paiement de 1 MAD pour contrôler le refus du service.
4. **Médecin.** Ajouter une charge de 200 MAD et comparer la même période avant et après. Le solde du cabinet diminue. La facture du patient reste inchangée.
5. **Administration.** Créer un compte de démonstration et changer ses rôles. Le service protège le dernier administrateur actif.

**Ctrl+K** ouvre la recherche des rubriques autorisées. Dans **Consultations**, le filtre `rdv=123` retrouve exactement la consultation du rendez-vous 123. Le compteur indique le nombre de lignes d’intervention. Le total en MAD tient compte des quantités et des tarifs enregistrés. La recherche générale de patients accepte aussi `nom=El Azmi` pour un nom exact. Dans **Patients**, le menu **Trier par** classe tous les résultats avant pagination. Un clic sur l’en-tête d’une autre liste agit sur la page visible. La pagination indique le total filtré. Une annulation de lecture ignore les résultats et attend la fin de la requête avant de rendre la connexion. Elle conserve la sélection précédente.

## Organisation du projet

| Chemin | Responsabilité |
|---|---|
| `src/main/java/ma/dentalPro/config` | Chargement des propriétés externes et assemblage des composants |
| `ui/modules/authentication`, `service/security` | Connexion, profil, mot de passe et session |
| `cabinet/ui` | WorkspaceFrame, CabinetController et son modèle de page, PatientFormController, agenda, caisse et aperçu imprimable |
| `cabinet/dto` | Rubriques, actions, saisies et tableaux de résultats |
| `cabinet/service` | Contrôle d’accès et transaction dans PracticeService, planification dans AppointmentService, caisse dans BillingService, antécédents dans MedicalHistoryService |
| `cabinet/repository` | Requêtes JDBC paramétrées, projections, écritures et verrous |
| `db`, `scripts`, `verification` | Schéma, installation et tests reproductibles |

Les noms abrégés des packages sont relatifs à `src/main/java/ma/dentalPro`. L’interface active passe par CabinetService. Les composants pédagogiques Auth et Patient du support initial sont conservés.

## Données et recette

Le lanceur génère des identifiants MySQL aléatoires dans **%LOCALAPPDATA%\Dental2611**. Garder ce répertoire privé. Les comptes JDBC des bases **dental2611** et **dental2611_evaluation** sont distincts. La première sert à la présentation. La seconde contient les essais automatisés. Le code partagé ne contient pas les mots de passe locaux de MySQL. Les comptes de démonstration sont publics et destinés exclusivement aux données fictives.

Dans PowerShell, à partir de la racine de ce projet, lancer la suite après compilation.

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Verifier.ps1
```

L’option `-SansBase` limite la suite aux contrôles autonomes. La suite complète ajoute des enregistrements fictifs dans la base de recette et annule le jeu volumineux après les mesures. Le script [04-controles.sql](db/04-controles.sql) permet de relire les soldes et les contrôles d’intégrité sans modifier de lignes.

Pour un serveur MySQL géré séparément, sélectionner une base **neuve** en utf8mb4, exécuter [schema.sql](db/schema.sql) une seule fois. Ce fichier regroupe 01, 02 et 03. Ne pas cumuler les deux méthodes. Créer un compte limité à SELECT, INSERT, UPDATE, DELETE sur cette base. La livraison contient `target/application.properties` à côté du JAR. Le mot de passe est volontairement vide. Renseigner dataSource.url, dataSource.user et dataSource.pass avant tout lancement direct. Pour un chemin personnalisé, copier ce modèle dans un dossier privé, compléter les propriétés et lancer directement `java "-Ddentalpro.config=C:\chemin\cabinet.properties" -jar target/dental2611-1.2.0.jar`. Cette méthode ne passe pas par le lanceur Windows.

Voir le [parcours en images de la version 1.1](docs/Parcours-1.1.md) et les [tests de la version livrée](docs/Recette-1.2.md).
