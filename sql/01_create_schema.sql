BEGIN;

CREATE SCHEMA IF NOT EXISTS creditrisk;

CREATE TABLE IF NOT EXISTS creditrisk.dim_profil (
    id_profil INTEGER PRIMARY KEY,
    age SMALLINT NOT NULL CHECK (age > 0),
    statut_sexe_code VARCHAR(4) NOT NULL,
    statut_sexe TEXT NOT NULL,
    logement_code VARCHAR(4) NOT NULL,
    logement TEXT NOT NULL,
    anciennete_residence SMALLINT NOT NULL CHECK (anciennete_residence BETWEEN 1 AND 4),
    anciennete_emploi_code VARCHAR(4) NOT NULL,
    anciennete_emploi TEXT NOT NULL,
    emploi_code VARCHAR(4) NOT NULL,
    emploi TEXT NOT NULL,
    nb_personnes_charge SMALLINT NOT NULL CHECK (nb_personnes_charge > 0),
    telephone_code VARCHAR(4) NOT NULL,
    telephone TEXT NOT NULL,
    travailleur_etranger_code VARCHAR(4) NOT NULL,
    travailleur_etranger TEXT NOT NULL,
    UNIQUE (age, statut_sexe_code, logement_code, anciennete_residence,
            anciennete_emploi_code, emploi_code, nb_personnes_charge,
            telephone_code, travailleur_etranger_code)
);

CREATE TABLE IF NOT EXISTS creditrisk.dim_situation_financiere (
    id_situation INTEGER PRIMARY KEY,
    compte_courant_code VARCHAR(4) NOT NULL,
    compte_courant TEXT NOT NULL,
    historique_credit_code VARCHAR(4) NOT NULL,
    historique_credit TEXT NOT NULL,
    epargne_code VARCHAR(4) NOT NULL,
    epargne TEXT NOT NULL,
    patrimoine_code VARCHAR(4) NOT NULL,
    patrimoine TEXT NOT NULL,
    autres_echeances_code VARCHAR(4) NOT NULL,
    autres_echeances TEXT NOT NULL,
    nb_credits_existants SMALLINT NOT NULL CHECK (nb_credits_existants > 0),
    UNIQUE (compte_courant_code, historique_credit_code, epargne_code,
            patrimoine_code, autres_echeances_code, nb_credits_existants)
);

CREATE TABLE IF NOT EXISTS creditrisk.dim_credit (
    id_credit INTEGER PRIMARY KEY,
    motif_credit_code VARCHAR(4) NOT NULL,
    motif_credit TEXT NOT NULL,
    garants_code VARCHAR(4) NOT NULL,
    garants TEXT NOT NULL,
    UNIQUE (motif_credit_code, garants_code)
);

-- Grain : un dossier de crédit du fichier source.
-- id_dossier correspond au numéro de ligne de données (index à partir de 1).
CREATE TABLE IF NOT EXISTS creditrisk.fact_credit (
    id_dossier INTEGER PRIMARY KEY CHECK (id_dossier > 0),
    id_profil INTEGER NOT NULL REFERENCES creditrisk.dim_profil (id_profil),
    id_situation INTEGER NOT NULL REFERENCES creditrisk.dim_situation_financiere (id_situation),
    id_credit INTEGER NOT NULL REFERENCES creditrisk.dim_credit (id_credit),
    montant_credit INTEGER NOT NULL CHECK (montant_credit > 0),
    duree_mois SMALLINT NOT NULL CHECK (duree_mois > 0),
    taux_echeance SMALLINT NOT NULL CHECK (taux_echeance BETWEEN 1 AND 4),
    mauvais_risque SMALLINT NOT NULL CHECK (mauvais_risque IN (0, 1))
);

CREATE INDEX IF NOT EXISTS idx_fact_profil ON creditrisk.fact_credit (id_profil);
CREATE INDEX IF NOT EXISTS idx_fact_situation ON creditrisk.fact_credit (id_situation);
CREATE INDEX IF NOT EXISTS idx_fact_credit ON creditrisk.fact_credit (id_credit);

COMMIT;
