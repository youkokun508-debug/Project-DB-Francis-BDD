PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS joueur (
	id INTEGER NOT NULL,
	pseudo VARCHAR(255) NOT NULL UNIQUE,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS personnage (
	id INTEGER NOT NULL,
	HP INTEGER NOT NULL,
	ATT INTEGER NOT NULL,
	DEF INTEGER NOT NULL,
	nom VARCHAR(255) NOT NULL UNIQUE,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS monstre (
	id INTEGER NOT NULL,
	HP INTEGER NOT NULL,
	ATT INTEGER NOT NULL,
	DEF INTEGER NOT NULL,
	nom VARCHAR(255) NOT NULL UNIQUE,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS rarete (
	id INTEGER NOT NULL,
	nom VARCHAR(255) NOT NULL UNIQUE,
	drop_rate REAL NOT NULL,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS objet (
	id INTEGER NOT NULL,
	id_rarete INTEGER NOT NULL,
	HP INTEGER NOT NULL DEFAULT 0,
	ATT INTEGER NOT NULL DEFAULT 0,
	DEF INTEGER NOT NULL DEFAULT 0,
	nom VARCHAR(255) NOT NULL UNIQUE,
	type VARCHAR(255) NOT NULL,
	consumable BOOLEAN NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_rarete) REFERENCES rarete (id)
);

CREATE TABLE IF NOT EXISTS monstre_objet (
	id INTEGER NOT NULL,
	id_monstre INTEGER NOT NULL,
	id_object INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_monstre) REFERENCES monstre (id),
	FOREIGN KEY (id_object) REFERENCES objet (id)
);

CREATE TABLE IF NOT EXISTS vague (
	id INTEGER NOT NULL,
	start_vague INTEGER NOT NULL,
	end_vague INTEGER NOT NULL,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS vague_monstre (
	id INTEGER NOT NULL,
	id_monstre INTEGER NOT NULL,
	id_vague INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_monstre) REFERENCES monstre (id),
	FOREIGN KEY (id_vague) REFERENCES vague (id)
);

CREATE TABLE IF NOT EXISTS difficulte (
	id INTEGER NOT NULL,
	lap INTEGER NOT NULL UNIQUE,
	multi_hp REAL NOT NULL,
	multi_att REAL NOT NULL,
	multi_def REAL NOT NULL,
	multi_drop REAL NOT NULL,
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS score (
	id INTEGER NOT NULL,
	valeur INTEGER NOT NULL,
	id_joueur INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_joueur) REFERENCES joueur (id)
);

CREATE TABLE IF NOT EXISTS save (
	id INTEGER NOT NULL,
	score INTEGER NOT NULL DEFAULT 0,
	id_joueur INTEGER NOT NULL,
	vague_actuel INTEGER NOT NULL DEFAULT 1,
	PRIMARY KEY (id),
	FOREIGN KEY (id_joueur) REFERENCES joueur (id)
);

CREATE TABLE IF NOT EXISTS team (
	id INTEGER NOT NULL,
	id_personnage INTEGER NOT NULL,
	id_save INTEGER NOT NULL,
	hp_actuel INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_personnage) REFERENCES personnage (id),
	FOREIGN KEY (id_save) REFERENCES save (id)
);

CREATE TABLE IF NOT EXISTS inventaire (
	id INTEGER NOT NULL,
	id_object INTEGER NOT NULL,
	id_save INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_object) REFERENCES objet (id),
	FOREIGN KEY (id_save) REFERENCES save (id)
);

CREATE TABLE IF NOT EXISTS equipement (
	id INTEGER NOT NULL,
	id_save INTEGER NOT NULL,
	id_personnage INTEGER NOT NULL,
	id_object INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_save) REFERENCES save (id),
	FOREIGN KEY (id_personnage) REFERENCES personnage (id),
	FOREIGN KEY (id_object) REFERENCES objet (id)
);

CREATE TABLE IF NOT EXISTS monstre_vivant_vague (
	id INTEGER NOT NULL,
	id_vague INTEGER NOT NULL,
	id_save INTEGER NOT NULL,
	hp_actuel INTEGER NOT NULL,
	id_monstre INTEGER NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (id_vague) REFERENCES vague (id),
	FOREIGN KEY (id_save) REFERENCES save (id),
	FOREIGN KEY (id_monstre) REFERENCES monstre (id)
);

INSERT INTO joueur (id, pseudo) VALUES
	(1, 'Player1'),
	(2, 'Player2'),
	(3, 'Player3');

INSERT INTO personnage (id, HP, ATT, DEF, nom) VALUES
	(1, 100, 15, 10, 'Guerrier'),
	(2, 80, 20, 5, 'Mage'),
	(3, 90, 18, 7, 'Archer'),
	(4, 85, 22, 8, 'Voleur'),
	(5, 110, 14, 12, 'Paladin'),
	(6, 70, 25, 3, 'Sorcier'),
	(7, 120, 17, 15, 'Chevalier'),
	(8, 95, 19, 9, 'Moine'),
	(9, 105, 23, 6, 'Berserker'),
	(10, 100, 16, 11, 'Chasseur'),
	(11, 90, 18, 8, 'Druide'),
	(12, 75, 24, 4, 'Nécromancien'),
	(13, 85, 15, 6, 'Barde'),
	(14, 100, 21, 10, 'Samouraï'),
	(15, 115, 16, 14, 'Templier');

INSERT INTO monstre (id, HP, ATT, DEF, nom) VALUES
	(1, 50, 10, 5, 'Goblin'),
	(2, 120, 20, 8, 'Orc'),
	(3, 300, 35, 20, 'Dragon'),
	(4, 70, 12, 6, 'Zombie'),
	(5, 200, 25, 15, 'Troll'),
	(6, 100, 18, 10, 'Spectre'),
	(7, 250, 30, 25, 'Golem'),
	(8, 150, 22, 12, 'Vampire'),
	(9, 180, 28, 18, 'Loup-Garou'),
	(10, 90, 15, 7, 'Squelette'),
	(11, 80, 14, 6, 'Araignée géante'),
	(12, 220, 27, 16, 'Minotaure'),
	(13, 200, 32, 14, 'Liche'),
	(14, 280, 33, 19, 'Hydre'),
	(15, 160, 20, 22, 'Gargouille');

INSERT INTO rarete (id, nom, drop_rate) VALUES
	(1, 'commune', 0.7),
	(2, 'rare', 0.25),
	(3, 'épique', 0.04),
	(4, 'légendaire', 0.01);

INSERT INTO objet (id, id_rarete, HP, ATT, DEF, nom, type, consumable) VALUES
	(1, 1, 50, 0, 0, 'Potion de soin', 'consommable', 1),
	(2, 1, 0, 5, 0, 'Épée en fer rouillée', 'arme', 0),
	(3, 1, 0, 0, 3, 'Bouclier en bois', 'armure', 0),
	(4, 2, 0, 10, 5, 'Anneau magique', 'accessoire', 0),
	(5, 2, 0, 0, 10, 'Bouclier en acier', 'armure', 0),
	(6, 2, 0, 12, 0, 'Arc long', 'arme', 0),
	(7, 3, 0, 20, 0, 'Dague empoisonnée', 'arme', 0),
	(8, 3, 0, 0, 20, 'Bouclier en mithril', 'armure', 0),
	(9, 4, 0, 150, -50, 'Excalibur', 'arme', 0),
	(10, 3, 0, 0, 20, 'Cape d''invisibilité', 'armure', 0),
	(11, 2, 0, 5, 5, 'Bottes de vitesse', 'armure', 0),
	(12, 4, 0, 200, -500, 'Lame Vorpaline', 'arme', 0),
	(13, 2, 150, 0, 0, 'Grande potion de soin', 'consommable', 1),
	(14, 2, 0, 10, 0, 'Élixir de force', 'consommable', 1),
	(15, 2, 0, 15, 0, 'Hache de guerre', 'arme', 0),
	(16, 1, 0, 0, 4, 'Casque en fer', 'armure', 0),
	(17, 3, 0, 15, 15, 'Amulette du dragon', 'accessoire', 0),
	(18, 4, 50, 120, 0, 'Bâton de l''archimage', 'arme', 0);

INSERT INTO monstre_objet (id, id_monstre, id_object) VALUES
	(1, 1, 1),
	(2, 1, 2),
	(3, 2, 2),
	(4, 2, 3),
	(5, 3, 3),
	(6, 3, 9),
	(7, 3, 12),
	(8, 4, 1),
	(9, 4, 3),
	(10, 5, 2),
	(11, 5, 5),
	(12, 6, 4),
	(13, 6, 10),
	(14, 7, 5),
	(15, 7, 8),
	(16, 8, 6),
	(17, 8, 7),
	(18, 9, 7),
	(19, 9, 11),
	(20, 10, 1),
	(21, 10, 2),
	(22, 11, 1),
	(23, 11, 16),
	(24, 12, 15),
	(25, 12, 13),
	(26, 13, 14),
	(27, 13, 18),
	(28, 14, 17),
	(29, 14, 9),
	(30, 15, 5),
	(31, 15, 16);

INSERT INTO vague (id, start_vague, end_vague) VALUES
	(1, 1, 5),
	(2, 6, 10),
	(3, 11, 15),
	(4, 16, 20),
	(5, 21, 25),
	(6, 26, 30);

INSERT INTO vague_monstre (id, id_monstre, id_vague) VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 4, 2),
	(4, 10, 2),
	(5, 5, 3),
	(6, 6, 3),
	(7, 7, 4),
	(8, 8, 4),
	(9, 9, 5),
	(10, 3, 6);

INSERT INTO difficulte (id, lap, multi_hp, multi_att, multi_def, multi_drop) VALUES
	(1, 1, 1.0, 1.0, 1.0, 1.0),
	(2, 2, 1.2, 1.1, 1.1, 1.0),
	(3, 3, 1.5, 1.3, 1.2, 1.0),
	(4, 4, 1.8, 1.5, 1.35, 1.1),
	(5, 5, 2.2, 1.8, 1.5, 1.2),
	(6, 6, 2.7, 2.1, 1.7, 1.3),
	(7, 7, 3.3, 2.5, 1.9, 1.4),
	(8, 8, 4.0, 3.0, 2.2, 1.5),
	(9, 9, 5.0, 3.6, 2.5, 1.6),
	(10, 10, 6.0, 4.2, 2.8, 1.8);

INSERT INTO score (id, valeur, id_joueur) VALUES
	(1, 100, 1),
	(2, 200, 2),
	(3, 150, 3);

INSERT INTO save (id, score, id_joueur, vague_actuel) VALUES
	(1, 100, 1, 1),
	(2, 200, 2, 11),
	(3, 150, 3, 6);

INSERT INTO team (id, id_personnage, id_save, hp_actuel) VALUES
	(1, 1, 1, 100),
	(2, 2, 1, 80),
	(3, 3, 1, 90),
	(4, 5, 2, 110),
	(5, 6, 2, 60),
	(6, 4, 2, 85),
	(7, 7, 3, 120),
	(8, 11, 3, 90);

INSERT INTO inventaire (id, id_object, id_save) VALUES
	(1, 1, 1),
	(2, 1, 1),
	(3, 13, 2),
	(4, 14, 2),
	(5, 1, 3);

INSERT INTO equipement (id, id_save, id_personnage, id_object) VALUES
	(1, 1, 1, 2),
	(2, 1, 1, 3),
	(3, 1, 2, 4),
	(4, 1, 3, 6),
	(5, 2, 5, 5),
	(6, 2, 6, 17),
	(7, 2, 4, 7),
	(8, 3, 7, 8),
	(9, 3, 7, 16),
	(10, 3, 11, 11);

INSERT INTO monstre_vivant_vague (id, id_vague, id_save, hp_actuel, id_monstre) VALUES
	(1, 1, 1, 50, 1),
	(2, 1, 1, 120, 2),
	(3, 3, 2, 150, 5),
	(4, 3, 2, 100, 6),
	(5, 2, 3, 70, 4),
	(6, 2, 3, 45, 10);
