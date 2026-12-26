# CreditRisk BI — Reporting décisionnel

Rapport Power BI au format PBIP, connecté au Data Warehouse PostgreSQL sur Neon.

- Vue exécutive : indicateurs de synthèse du portefeuille historique.
- Segmentation : profils des dossiers et caractéristiques financières.
- Facteurs de risque : comparaison descriptive des taux par segment.
- Credit Scoring : scores XGBoost, signalements et évaluation sur le test indépendant.

La table de scoring est reliée à fact_credit par id_dossier. Les performances de classification et l'AUC sont calculées sur le test indépendant, dans le contexte des filtres. Le graphique d'importance provient des cinq principales variables mesurées par permutation sur l'ensemble du test du Sprint 4 ; il s'agit d'une référence globale fixe. Les scores représentent une estimation non calibrée de la classe historique de risque UCI et non une probabilité de défaut bancaire validée.
