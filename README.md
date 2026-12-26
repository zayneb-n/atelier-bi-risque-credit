# Atelier BI – Prédiction du risque de défaut de paiement client

Projet académique en cours de réalisation dans le cadre du module **Atelier Business Intelligence** (M2 Business Analytics, Esprit School of Business, classe 2BA5).
Enseignant : M. Anis Ben Haddada.

**Auteure :** Zeineb Nouiri (réalisation individuelle proposée, responsabilités Scrum et techniques assumées par une seule personne)

## 1. Problématique métier

Comment prédire le risque de défaut de paiement d'un client à partir de son profil et de son historique, afin d'aider le service crédit à fixer les limites de crédit et à cibler les relances ?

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
| 2 | 23–27/11 | SCRUM-7 | ETL et Data Warehouse PostgreSQL |
| 3 | 30/11–04/12 | SCRUM-8 | Reporting Power BI descriptif |
| 4 | 07–11/12 | SCRUM-9 | Modèles évalués et scoring |
| 5 | 14–18/12 | SCRUM-10 | Intégration, validation, livraison |

36 tickets, 122 Story Points prévisionnels. Livraison de référence : 20 décembre ; soutenance : 29 décembre 2026.

Jira : https://zeineb-atelier-bi.atlassian.net

## 4. Organisation du dépôt

```
data/
  raw/          Données brutes, telles que téléchargées (non modifiées)
  processed/    Jeu de données préparé, prêt pour la modélisation
notebooks/      Notebooks Jupyter (exploration, préparation, modélisation, évaluation)
src/            Scripts Python réutilisables (acquisition, ETL, ML)
sql/            Scripts SQL du Data Warehouse (prévu)
models/         Modèles et métadonnées (prévu)
tests/          Contrôles et tests (prévu)
dashboard/      Tableau de bord Power BI (.pbix) et son export PDF
docs/
  scrum/        Product Backlog, Sprint Backlogs, Reviews, Rétrospectives, dailies, Excel de suivi
  crisp-dm/     Note de cadrage, dictionnaire de données, journal des transformations
  rapport/      Rapport final (PDF) et support de soutenance
```

## 5. Préparer l’environnement

Prérequis : Python 3.10 ou plus récent.

```bash
# 1. Installer les dépendances
pip install -r requirements.txt

# 2. Télécharger les données brutes dans data/raw/
python src/download_data.py

# 3. Après création des notebooks, les exécuter dans l'ordre
jupyter notebook notebooks/
```

## 6. Outils

| Catégorie | Outil |
|---|---|
| Gestion de projet agile | Jira (Scrum) |
| Versionnement | GitHub |
| Préparation des données | Python (pandas) |
| Entrepôt de données | PostgreSQL |
| Analyse et modélisation | Python (scikit-learn, XGBoost, SHAP) |
| Visualisation et BI | Power BI |
| Documentation | Markdown, Word |

## 7. Usage de l'IA

Conformément au cahier des charges, l'usage d'outils d'IA comme aide est déclaré dans le rapport (outil, usage, parties concernées).

## 8. État actuel

Le dépôt démarre avec le cadrage et un script d’acquisition à tester. Les composants techniques et les résultats seront ajoutés au fil des sprints. Le projet est un démonstrateur académique sans décision automatisée réelle de crédit.

Note de cadrage : [PDF](docs/crisp-dm/Note_de_cadrage_CreditRisk_BI.pdf).
