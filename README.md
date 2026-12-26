# Atelier BI – Prédiction du risque de défaut de paiement client

Projet académique en cours de réalisation dans le cadre du module **Atelier Business Intelligence** (M2 Business Analytics, Esprit School of Business, classe 2BA5).
Enseignant : M. Anis Ben Haddada.

**Auteure :** Zeineb Nouiri (réalisation individuelle, responsabilités Scrum et techniques assumées par une seule personne ; modalités soumises à la validation pédagogique).

## 1. Problématique métier

Comment exploiter les caractéristiques des dossiers de crédit pour identifier les profils associés à un mauvais risque et fournir des indicateurs d’aide à la décision au service crédit ?

**Critère de succès :** objectif expérimental de rappel d’au moins 70 % sur la classe « mauvais risque » et analyse de trois facteurs prédictifs. La cible historique est une classe de risque et non un défaut observé à horizon défini.

## 2. Données

- **Source :** Statlog (German Credit Data), UCI Machine Learning Repository – https://archive.ics.uci.edu/dataset/144/statlog+german+credit+data
- **Volume :** 1 000 observations, 20 variables explicatives + 1 variable cible (bon / mauvais risque)
- **Licence :** CC BY 4.0 – Hofmann, H. (1994), DOI : https://doi.org/10.24432/C5NC77
- **Données publiques sans identifiants directs documentés ; certaines caractéristiques individuelles nécessitent une analyse des biais.**

## 3. Méthodologie

- **Scrum** pour l'organisation du travail (Jira : backlog, sprints, burndown, vélocité).
- **CRISP-DM** pour la démarche analytique, de la compréhension métier à la restitution.
- Cycles pédagogiques de cinq jours ouvrés. Dates de référence distinctes des dates réelles du rattrapage.

| Sprint | Dates prévues (2026) | Epic Jira | Incrément prévu |
|---|---|---|---|
| 0 | 02–06/11 | SCRUM-5 | Note de cadrage et initialisation |
| 1 | 16–20/11 | SCRUM-6 | Analyse métier, EDA et qualité |
| 2 | 23–27/11 | SCRUM-7 | ETL et Data Warehouse PostgreSQL sur Neon |
| 3 | 30/11–04/12 | SCRUM-8 | Reporting Power BI descriptif |
| 4 | 07–11/12 | SCRUM-9 | Modèles évalués et scoring |
| 5 | 14–18/12 | SCRUM-10 | Intégration, validation, livraison |

36 tickets, 122 Story Points prévisionnels. Livraison de référence : 20 décembre ; soutenance : 29 décembre 2026.

Jira : https://zeineb-atelier-bi.atlassian.net

## 4. Organisation du dépôt

```
data/
  raw/          Données brutes et source UCI
  processed/    Jeu de données préparé, prêt pour la modélisation
notebooks/      Notebooks Google Colab (exploration, ETL, modélisation)
src/            Scripts Python réutilisables
sql/            Scripts SQL du Data Warehouse
models/         Modèles et métadonnées (prévu)
tests/          Contrôles et tests (prévu)
dashboard/      Tableau de bord Power BI (.pbix) et son export PDF
docs/
  scrum/        Product Backlog, Sprint Backlogs, Reviews, Rétrospectives, dailies, Excel de suivi
  crisp-dm/     Cadrage et livrables techniques par sprint
  rapport/      Rapport final (PDF) et support de soutenance
```

## 5. Architecture technique

```mermaid
flowchart LR
    A[German Credit Data - UCI] --> B[Google Colab - Python / Pandas]
    B --> C[PostgreSQL - Neon]
    C --> D[Power BI]
    B --> E[Modélisation prédictive prévue]
```

Les données sources sont conservées dans `data/raw/`. L'exploration et le pipeline ETL sont développés dans Google Colab. L'entrepôt PostgreSQL est hébergé sur Neon, dans la base `creditrisk_dw` et le schéma `creditrisk`. La connexion utilise le secret Colab `DATABASE_URL`, sans identifiants dans le dépôt. Le futur reporting Power BI s'appuiera sur les tables dimensionnelles de l'entrepôt.

Le grain de la table de faits est un dossier de crédit. Les trois dimensions décrivent le profil, la situation financière et le motif de crédit avec les garants. Les modalités UCI sont décodées et leurs codes d'origine sont conservés. Aucune date ni aucun identifiant client réel n'est inventé.

## 6. Outils

| Catégorie | Outil |
|---|---|
| Gestion de projet agile | Jira (Scrum) |
| Versionnement | GitHub |
| Exploration et préparation | Google Colab, Python, pandas |
| Modélisation dimensionnelle | Graphviz, SQL |
| Entrepôt de données | PostgreSQL Cloud (Neon) |
| Connexion Python à PostgreSQL | Psycopg |
| Modélisation prédictive prévue | scikit-learn, XGBoost, SHAP |
| Visualisation décisionnelle prévue | Power BI |
| Documentation | Markdown, Word, PDF |

## 7. Usage de l'IA

Conformément au cahier des charges, l'usage d'outils d'IA comme aide est déclaré dans le rapport (outil, usage, parties concernées).

## 8. État actuel

Les premiers incréments couvrent le cadrage, la compréhension du métier, l'exploration des données et la construction de l'entrepôt.

| Élément | Livrable |
|---|---|
| Cadrage | [Note de cadrage](docs/crisp-dm/Note_de_cadrage_CreditRisk_BI.pdf) |
| Analyse des données | [Notebook du Sprint 1](notebooks/01_data_understanding.ipynb) |
| Modèle dimensionnel | [Schéma en étoile](docs/crisp-dm/sprint-2/schema_en_etoile.png) |
| Définition des tables | [Script SQL](sql/01_create_schema.sql) |
| Préparation et chargement | [Notebook ETL du Sprint 2](notebooks/02_data_preparation_etl.ipynb) |

Le jeu de données contient 1 000 dossiers, dont 700 bons risques et 300 mauvais risques. Le montant total de référence est de 3 271 258 unités source. Ces valeurs servent à vérifier la cohérence de la table de faits et du reporting.

Le projet reste un démonstrateur académique. La classe de risque historique ne correspond pas à un défaut observé à un horizon défini et ne justifie pas une décision automatique de crédit.
