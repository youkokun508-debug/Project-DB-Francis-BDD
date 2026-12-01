CREATE TABLE IF NOT EXISTS "monstre" (
	"id" INTEGER NOT NULL,
	"HP" INTEGER,
	"Att" INTEGER,
	"DEF" INTEGER,
	"nom" VARCHAR,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "vague_monstre"("id_monstre")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "OBJECT"("id_monstre")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "monstre_vivian_vague"("id_monstre")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "vague" (
	"id" INTEGER NOT NULL,
	"vague" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "vague_monstre"("id_vague")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "vague_monstre" (
	"id" INTEGER NOT NULL,
	"id_monstre" INTEGER,
	"id_vague" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "rareté" (
	"id" INTEGER NOT NULL,
	"nom" VARCHAR,
	"drop_rate" REAL,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "OBJECT"("id_rareté")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "personnage" (
	"id" INTEGER NOT NULL,
	"HP" INTEGER,
	"ATT" INTEGER,
	"DEF" INTEGER,
	"nom" VARCHAR,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "team"("id_personnage")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "OBJECT" (
	"id" INTEGER NOT NULL,
	"id_rareté" INTEGER,
	"id_monstre" INTEGER,
	"HP" INTEGER,
	"ATT" INTEGER,
	"DEF" INTEGER,
	"nom" VARCHAR,
	"type" VARCHAR,
	"consomable" BOOLEAN,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "inventaire"("id_object")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "equipement"("id_object")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "team" (
	"id" INTEGER NOT NULL,
	"id_personnage" INTEGER,
	"id_save" INTEGER,
	"hp_actuel" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_save") REFERENCES "save"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "save" (
	"id" INTEGER NOT NULL,
	"score" INTEGER,
	"id_joueur" INTEGER,
	"vague_actuel" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "inventaire"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "equipement"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "inventaire" (
	"id" INTEGER NOT NULL,
	"id_object" INTEGER,
	"id_save" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "monstre_vivian_vague" (
	"id" INTEGER NOT NULL,
	"id_vague" INTEGER,
	"id_save" INTEGER,
	"hp_actuel" INTEGER,
	"id_monstre" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_save") REFERENCES "save"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_vague") REFERENCES "vague"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "joueur" (
	"id" INTEGER NOT NULL,
	"pseudo" VARCHAR,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "save"("id_joueur")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "equipement" (
	"id" INTEGER NOT NULL,
	"id_save" INTEGER,
	"id_personnage" INTEGER,
	"id_object" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_personnage") REFERENCES "personnage"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "difficulté" (
	"id" INTEGER NOT NULL,
	"Lap" INTEGER,
	"multi_hp" INTEGER,
	"multi_att" INTEGER,
	"multi_def" INTEGER,
	"multi_drop" INTEGER,
	PRIMARY KEY("id")
);
