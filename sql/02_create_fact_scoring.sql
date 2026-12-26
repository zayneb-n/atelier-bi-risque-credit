CREATE TABLE IF NOT EXISTS creditrisk.fact_scoring (
    id_dossier INTEGER PRIMARY KEY
        REFERENCES creditrisk.fact_credit(id_dossier),
    probabilite_mauvais_risque DOUBLE PRECISION NOT NULL
        CHECK (probabilite_mauvais_risque BETWEEN 0 AND 1),
    score_risque DOUBLE PRECISION NOT NULL
        CHECK (score_risque BETWEEN 0 AND 100),
    prediction_mauvais_risque SMALLINT NOT NULL
        CHECK (prediction_mauvais_risque IN (0, 1)),
    segment_evaluation TEXT NOT NULL
        CHECK (segment_evaluation IN ('developpement_hors_pli', 'test_independant')),
    modele TEXT NOT NULL,
    seuil DOUBLE PRECISION NOT NULL CHECK (seuil > 0 AND seuil < 1),
    CHECK (ABS(score_risque - 100 * probabilite_mauvais_risque) < 0.0001),
    CHECK (prediction_mauvais_risque =
           CASE WHEN probabilite_mauvais_risque >= seuil THEN 1 ELSE 0 END)
);
