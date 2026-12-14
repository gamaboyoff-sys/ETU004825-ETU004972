CREATE TABLE motos    (id INTEGER PRIMARY KEY, immatriculation TEXT NOT NULL UNIQUE);
CREATE TABLE livreurs (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);
CREATE TABLE depots   (id INTEGER PRIMARY KEY, nom TEXT NOT NULL UNIQUE);
CREATE TABLE zones    (id INTEGER PRIMARY KEY, nom TEXT NOT NULL UNIQUE);


CREATE TABLE trajets (
    depot_id    INTEGER NOT NULL REFERENCES depots(id),
    zone_id     INTEGER NOT NULL REFERENCES zones(id),
    distance_km REAL    NOT NULL CHECK (distance_km > 0),
    PRIMARY KEY (depot_id, zone_id)
);


CREATE TABLE tournees (
    id         INTEGER PRIMARY KEY,
    livreur_id INTEGER NOT NULL REFERENCES livreurs(id),
    moto_id    INTEGER NOT NULL REFERENCES motos(id),
    depot_id   INTEGER NOT NULL,
    zone_id    INTEGER NOT NULL,
    debut      TEXT    NOT NULL CHECK (debut IS strftime('%Y-%m-%d %H:%M', debut)),
    fin        TEXT    NOT NULL CHECK (fin IS strftime('%Y-%m-%d %H:%M', fin)),
    recette    INTEGER NOT NULL CHECK (recette >= 0),
    carburant  INTEGER NOT NULL CHECK (carburant >= 0),
    FOREIGN KEY (depot_id, zone_id) REFERENCES trajets(depot_id, zone_id),
    CHECK (fin > debut)
);


CREATE TABLE pannes (
    id         INTEGER PRIMARY KEY,
    moto_id    INTEGER NOT NULL REFERENCES motos(id),
    date_debut TEXT    NOT NULL CHECK (date_debut IS date(date_debut)),
    date_fin   TEXT    CHECK (date_fin IS date(date_fin)),
    CHECK (date_fin >= date_debut)
);


CREATE TABLE versements_minimum (
    moto_id          INTEGER NOT NULL REFERENCES motos(id),
    date_application TEXT    NOT NULL CHECK (date_application IS date(date_application)),
    montant          INTEGER NOT NULL CHECK (montant >= 0),
    PRIMARY KEY (moto_id, date_application)
);

CREATE TABLE parametres_salaire (
    date_application TEXT PRIMARY KEY NOT NULL CHECK (date_application IS date(date_application)),
    pct_atteint      REAL NOT NULL CHECK (pct_atteint BETWEEN 0 AND 100),
    pct_non_atteint  REAL NOT NULL CHECK (pct_non_atteint BETWEEN 0 AND 100)
);


CREATE TRIGGER tournee_chevauche_ajout BEFORE INSERT ON tournees
WHEN EXISTS (SELECT 1 FROM tournees
             WHERE (moto_id = NEW.moto_id OR livreur_id = NEW.livreur_id)
               AND NEW.debut < fin AND NEW.fin > debut)
BEGIN
    SELECT RAISE(ABORT, 'Moto ou livreur déjà en tournée');
END;

CREATE TRIGGER tournee_chevauche_modif BEFORE UPDATE ON tournees
WHEN EXISTS (SELECT 1 FROM tournees
             WHERE id <> OLD.id
               AND (moto_id = NEW.moto_id OR livreur_id = NEW.livreur_id)
               AND NEW.debut < fin AND NEW.fin > debut)
BEGIN
    SELECT RAISE(ABORT, 'Moto ou livreur déjà en tournée');
END;