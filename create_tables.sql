CREATE DATABASE cooperative;

CREATE TABLE depot (
  id  INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
);

CREATE TABLE zone (
  id  INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
);

-- distance de l'ALLER, connue à l'avance pour le couple (dépôt, zone)
CREATE TABLE trajet (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  depot_id    INT NOT NULL,
  zone_id     INT NOT NULL,
  distance_km DECIMAL(8,2) NOT NULL CHECK (distance_km > 0),
  UNIQUE (depot_id, zone_id),
  FOREIGN KEY (depot_id) REFERENCES depot(id),
  FOREIGN KEY (zone_id)  REFERENCES zone(id)
);

CREATE TABLE moto (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  immatriculation VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE livreur (
  id  INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- le jour de la tournée = DATE(debut) ; un livreur et une moto par tournée
CREATE TABLE tournee (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  moto_id     INT NOT NULL,
  livreur_id  INT NOT NULL,
  trajet_id   INT NOT NULL,
  debut       DATETIME NOT NULL,
  fin         DATETIME NOT NULL,
  recette     DECIMAL(12,2) NOT NULL CHECK (recette >= 0),
  carburant   DECIMAL(12,2) NOT NULL CHECK (carburant >= 0),
  CHECK (fin > debut),
  INDEX idx_tournee_jour (debut),
  FOREIGN KEY (moto_id)    REFERENCES moto(id),
  FOREIGN KEY (livreur_id) REFERENCES livreur(id),
  FOREIGN KEY (trajet_id)  REFERENCES trajet(id)
);

CREATE TABLE panne (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  moto_id    INT NOT NULL,
  date_debut DATE NOT NULL,   -- inclus
  date_fin   DATE NOT NULL,   -- inclus
  CHECK (date_fin >= date_debut),
  INDEX idx_panne_moto (moto_id, date_debut, date_fin),
  FOREIGN KEY (moto_id) REFERENCES moto(id)
);

-- versement minimum par moto, historisé
CREATE TABLE versement_min_moto (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  moto_id    INT NOT NULL,
  date_effet DATE NOT NULL,
  montant    DECIMAL(12,2) NOT NULL CHECK (montant >= 0),
  UNIQUE (moto_id, date_effet),
  FOREIGN KEY (moto_id) REFERENCES moto(id)
);

-- pourcentages du salaire (25 % / 8 %), historisés
CREATE TABLE taux_salaire (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  date_effet DATE NOT NULL UNIQUE,
  taux_haut  DECIMAL(5,2) NOT NULL,
  taux_bas   DECIMAL(5,2) NOT NULL
);