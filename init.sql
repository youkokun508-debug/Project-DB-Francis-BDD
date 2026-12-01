CREATE TABLE IF NOT EXISTS "player" (
	"id" INTEGER NOT NULL,
	"username" VARCHAR,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "character" (
	"id" INTEGER NOT NULL,
	"HP" INTEGER,
	"ATT" INTEGER,
	"DEF" INTEGER,
	"name" VARCHAR,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "difficulty" (
	"id" INTEGER NOT NULL,
	"round" INTEGER,
	"multi_hp" INTEGER,
	"multi_att" INTEGER,
	"multi_def" INTEGER,
	"multi_drop" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "rarity" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"drop_rate" REAL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "monster" (
	"id" INTEGER NOT NULL,
	"HP" INTEGER,
	"Att" INTEGER,
	"DEF" INTEGER,
	"name" VARCHAR,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "wave" (
	"id" INTEGER NOT NULL,
	"wave_number" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "wave_monster" (
	"id" INTEGER NOT NULL,
	"monster_id" INTEGER,
	"wave_id" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("monster_id") REFERENCES "monster"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("wave_id") REFERENCES "wave"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "item" (
	"id" INTEGER NOT NULL,
	"rarity_id" INTEGER,
	"monster_id" INTEGER,
	"HP" INTEGER,
	"ATT" INTEGER,
	"DEF" INTEGER,
	"name" VARCHAR,
	"type" VARCHAR,
	"consumable" BOOLEAN,
	PRIMARY KEY("id"),
	FOREIGN KEY("rarity_id") REFERENCES "rarity"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("monster_id") REFERENCES "monster"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "savegame" (
	"id" INTEGER NOT NULL,
	"score" INTEGER,
	"player_id" INTEGER,
	"current_wave" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("player_id") REFERENCES "player"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "team" (
	"id" INTEGER NOT NULL,
	"character_id" INTEGER,
	"savegame_id" INTEGER,
	"current_hp" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("character_id") REFERENCES "character"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("savegame_id") REFERENCES "savegame"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "inventory" (
	"id" INTEGER NOT NULL,
	"item_id" INTEGER,
	"savegame_id" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("item_id") REFERENCES "item"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("savegame_id") REFERENCES "savegame"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "monster_in_wave" (
	"id" INTEGER NOT NULL,
	"wave_id" INTEGER,
	"savegame_id" INTEGER,
	"current_hp" INTEGER,
	"monster_id" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("savegame_id") REFERENCES "savegame"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("wave_id") REFERENCES "wave"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("monster_id") REFERENCES "monster"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "equipment" (
	"id" INTEGER NOT NULL,
	"savegame_id" INTEGER,
	"character_id" INTEGER,
	"item_id" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY("savegame_id") REFERENCES "savegame"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("character_id") REFERENCES "character"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY("item_id") REFERENCES "item"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "difficulty" (
	"id" INTEGER NOT NULL,
	"round" INTEGER,
	"multi_hp" INTEGER,
	"multi_att" INTEGER,
	"multi_def" INTEGER,
	"multi_drop" INTEGER,
	PRIMARY KEY("id")
);

INSERT OR IGNORE INTO "player" ("id", "username") VALUES
	(1, 'Astra'),
	(2, 'Nova'),
	(3, 'Orion');

INSERT OR IGNORE INTO "character" ("id", "HP", "ATT", "DEF", "name") VALUES
	(1, 120, 18, 12, 'Knight'),
	(2, 90, 24, 8, 'Mage'),
	(3, 105, 20, 10, 'Archer');

INSERT OR IGNORE INTO "difficulty" ("id", "round", "multi_hp", "multi_att", "multi_def", "multi_drop") VALUES
	(1, 1, 1, 1, 1, 1),
	(2, 5, 2, 2, 2, 1),
	(3, 10, 3, 3, 3, 2);

INSERT OR IGNORE INTO "rarity" ("id", "name", "drop_rate") VALUES
	(1, 'Common', 0.60),
	(2, 'Rare', 0.25),
	(3, 'Epic', 0.10),
	(4, 'Legendary', 0.05);

INSERT OR IGNORE INTO "monster" ("id", "HP", "Att", "DEF", "name") VALUES
	(1, 80, 12, 6, 'Slime'),
	(2, 140, 18, 10, 'Goblin'),
	(3, 260, 28, 16, 'Golem');

INSERT OR IGNORE INTO "wave" ("id", "wave_number") VALUES
	(1, 1),
	(2, 2),
	(3, 3);

INSERT OR IGNORE INTO "wave_monster" ("id", "monster_id", "wave_id") VALUES
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 1, 2),
	(5, 2, 3);

INSERT OR IGNORE INTO "item" ("id", "rarity_id", "monster_id", "HP", "ATT", "DEF", "name", "type", "consumable") VALUES
	(1, 1, 1, 20, 0, 0, 'Potion', 'Consumable', 1),
	(2, 2, 2, 0, 8, 4, 'Goblin Blade', 'Weapon', 0),
	(3, 3, 3, 30, 0, 12, 'Stone Shield', 'Armor', 0),
	(4, 4, 3, 50, 15, 8, 'Golem Heart', 'Artifact', 0);

INSERT OR IGNORE INTO "savegame" ("id", "score", "player_id", "current_wave") VALUES
	(1, 1250, 1, 1),
	(2, 4800, 2, 2),
	(3, 920, 3, 1);

INSERT OR IGNORE INTO "team" ("id", "character_id", "savegame_id", "current_hp") VALUES
	(1, 1, 1, 120),
	(2, 2, 1, 90),
	(3, 3, 2, 105),
	(4, 1, 3, 80);

INSERT OR IGNORE INTO "inventory" ("id", "item_id", "savegame_id") VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 3, 2),
	(4, 1, 3),
	(5, 4, 2);

INSERT OR IGNORE INTO "equipment" ("id", "savegame_id", "character_id", "item_id") VALUES
	(1, 1, 1, 2),
	(2, 2, 3, 3),
	(3, 3, 1, 1);

INSERT OR IGNORE INTO "monster_in_wave" ("id", "wave_id", "savegame_id", "current_hp", "monster_id") VALUES
	(1, 1, 1, 80, 1),
	(2, 2, 1, 140, 2),
	(3, 3, 2, 260, 3),
	(4, 2, 2, 90, 1);
