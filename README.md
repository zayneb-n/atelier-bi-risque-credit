# CreditRisk BI — Atelier Business Intelligence

**Zeineb Nouiri — Master 2 Business Analytics, Esprit School of Business (2BA5)**  
Enseignant : Anis Ben Haddada.

## Objectif

Ce projet individuel combine un entrepôt de données, un tableau de bord décisionnel et un modèle de classification pour analyser le risque associé aux dossiers de crédit.

Le jeu de données [Statlog German Credit Data](https://doi.org/10.24432/C5NC77) (Hans Hofmann, UCI, CC BY 4.0) contient 1 000 dossiers, 20 variables explicatives et une classe historique de risque. Il ne contient pas de date de défaut ni d'identifiant client direct.

## Démarche

Scrum organise le travail dans [Jira](https://zeineb-atelier-bi.atlassian.net). CRISP-DM structure l'analyse, de la compréhension métier à l'intégration du modèle. Les dates ci-dessous correspondent au planning pédagogique de référence, distinct des dates réelles du rattrapage.

| Sprint | Période prévue (2026) | Livrable |
|---|---|---|
| 0 | 02–06/11 | [Cadrage](docs/crisp-dm/sprint-0/) |
| 1 | 16–20/11 | [Exploration et qualité](docs/crisp-dm/sprint-1/) |
| 2 | 23–27/11 | [ETL et entrepôt de données](docs/crisp-dm/sprint-2/) |
| 3 | 30/11–04/12 | [Reporting descriptif](dashboard/) |
| 4 | 07–11/12 | [Modélisation et évaluation](docs/crisp-dm/sprint-4/) |
| 5 | 14–18/12 | [Intégration et validation](docs/crisp-dm/sprint-5/) |

## Architecture

```mermaid
flowchart LR
    U[German Credit Data] --> E[Exploration et ETL Python]
    E --> D[PostgreSQL Neon]
    U --> M[Modélisation XGBoost]
    M --> S[Scores et validation]
    S --> D
    D --> P[Power BI]
```

La base PostgreSQL `creditrisk_dw` comporte une table de faits au grain dossier, trois dimensions et une table de scoring reliée par `id_dossier`. Le secret Colab `DATABASE_URL` assure la connexion sans exposer les identifiants. Power BI utilise sa propre connexion PostgreSQL.

## Résultats

| Indicateur | Valeur |
|---|---:|
| Dossiers | 1 000 |
| Classe historique de mauvais risque | 300 (30 %) |
| Montant total, unité source | 3 271 258 |
| Modèle retenu | XGBoost |
| Seuil de classification | 0,14 |
| Scores intégrés | 1 000 |
| Dossiers signalés | 633 |
| Rappel sur le test indépendant | 88,3 % |
| Précision sur le test | 40,2 % |
| Accuracy sur le test | 57,0 % |
| ROC-AUC sur le test | 0,802 |

L'objectif expérimental de rappel de 70 % est atteint. Le seuil privilégie la détection des mauvais risques au prix de nombreux faux positifs (79 sur le test). Les scores ne sont pas des probabilités de défaut bancaire calibrées.

## Structure du dépôt

- [notebooks/](notebooks/) : exploration, ETL, modélisation et intégration.
- [data/](data/) : source UCI et scores par dossier.
- [models/](models/) : pipeline entraîné et métadonnées.
- [sql/](sql/) : schéma et contrôles PostgreSQL.
- [dashboard/](dashboard/) : projet Power BI PBIP et mesures DAX.
- [docs/crisp-dm/](docs/crisp-dm/) : cadrage et preuves techniques par sprint.

Les rapports académiques et les livrables Scrum sont destinés à Blackboard.
