# CreditRisk BI — Modèle dimensionnel

Le modèle en étoile repose sur une table de faits au grain d'un dossier de crédit. Les trois dimensions regroupent les attributs descriptifs du profil, de la situation financière et des caractéristiques catégorielles du crédit.

| Table | Clé primaire | Contenu |
|---|---|---|
| dim_profil | id_profil | Âge, situation personnelle, logement, résidence, emploi, personnes à charge, téléphone et travailleur étranger |
| dim_situation_financiere | id_situation | Compte courant, historique de crédit, épargne, patrimoine, autres échéances et crédits existants |
| dim_credit | id_credit | Motif du crédit et garants |
| fact_credit | id_dossier | Clés étrangères, montant, durée, taux d'échéance codé et classe de risque binaire |

Les dimensions sont dédupliquées sur leurs attributs et reliées à la table de faits par des relations 1:N. Les codes UCI sont conservés avec les libellés français correspondants. Les 20 variables explicatives sont conservées et la cible est recodée en 0 (bon risque) ou 1 (mauvais risque).

L'identifiant du dossier correspond à sa position dans le fichier brut de référence. Il ne représente pas un identifiant bancaire ni un client unique. Aucune dimension temporelle n'est créée, car la source ne fournit pas de dates. Le montant est exprimé dans l'unité historique source ; le taux d'échéance est une catégorie ordonnée, non un taux d'intérêt.

![Schéma en étoile](schema_en_etoile.png)
