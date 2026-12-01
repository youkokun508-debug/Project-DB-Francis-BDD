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

-- Additional players
INSERT OR IGNORE INTO "player" ("id", "username") VALUES
	(4, 'Luna'),
	(5, 'Phoenix'),
	(6, 'Sakura'),
	(7, 'Titan'),
	(8, 'Raven'),
	(9, 'Echo'),
	(10, 'Shadow'),
	(11, 'Blaze'),
	(12, 'Zephyr');

-- Additional characters
INSERT OR IGNORE INTO "character" ("id", "HP", "ATT", "DEF", "name") VALUES
	(4, 150, 14, 18, 'Paladin'),
	(5, 85, 28, 7, 'Assassin'),
	(6, 100, 22, 11, 'Druid'),
	(7, 130, 16, 16, 'Berserker'),
	(8, 95, 26, 9, 'Sorcerer'),
	(9, 110, 19, 14, 'Ranger'),
	(10, 140, 12, 20, 'Guardian'),
	(11, 88, 30, 6, 'Ninja'),
	(12, 115, 21, 13, 'Gladiator');

-- Additional difficulty levels
INSERT OR IGNORE INTO "difficulty" ("id", "round", "multi_hp", "multi_att", "multi_def", "multi_drop") VALUES
	(4, 15, 4, 4, 4, 3),
	(5, 20, 5, 5, 5, 3),
	(6, 25, 6, 6, 6, 4),
	(7, 30, 8, 8, 8, 5),
	(8, 40, 10, 10, 10, 6),
	(9, 50, 12, 12, 12, 8);

-- Additional monsters
INSERT OR IGNORE INTO "monster" ("id", "HP", "Att", "DEF", "name") VALUES
	(4, 220, 24, 14, 'Orc'),
	(5, 320, 32, 18, 'Dragon'),
	(6, 110, 16, 8, 'Skeleton'),
	(7, 180, 22, 12, 'Werewolf'),
	(8, 400, 38, 22, 'Troll'),
	(9, 150, 20, 10, 'Spider'),
	(10, 280, 30, 16, 'Minotaur'),
	(11, 500, 45, 25, 'Demon'),
	(12, 90, 14, 5, 'Bat'),
	(13, 350, 35, 20, 'Lich'),
	(14, 240, 26, 15, 'Vampire'),
	(15, 600, 50, 30, 'Ancient Dragon');

-- Additional waves
INSERT OR IGNORE INTO "wave" ("id", "wave_number") VALUES
	(4, 4),
	(5, 5),
	(6, 6),
	(7, 7),
	(8, 8),
	(9, 9),
	(10, 10),
	(11, 11),
	(12, 12);

-- Monsters assigned to waves
INSERT OR IGNORE INTO "wave_monster" ("id", "monster_id", "wave_id") VALUES
	(6, 6, 4),
	(7, 4, 4),
	(8, 7, 5),
	(9, 2, 5),
	(10, 8, 6),
	(11, 4, 6),
	(12, 9, 7),
	(13, 10, 7),
	(14, 5, 8),
	(15, 11, 8),
	(16, 12, 9),
	(17, 6, 9),
	(18, 13, 10),
	(19, 3, 10),
	(20, 14, 11),
	(21, 7, 11),
	(22, 15, 12),
	(23, 11, 12),
	(24, 5, 12),
	(25, 1, 4),
	(26, 9, 6),
	(27, 13, 11),
	(28, 8, 5);

-- Additional items
INSERT OR IGNORE INTO "item" ("id", "rarity_id", "monster_id", "HP", "ATT", "DEF", "name", "type", "consumable") VALUES
	(5, 1, 6, 15, 0, 0, 'Minor Potion', 'Consumable', 1),
	(6, 2, 4, 0, 12, 2, 'Orc Axe', 'Weapon', 0),
	(7, 3, 5, 0, 18, 10, 'Dragon Scale Armor', 'Armor', 0),
	(8, 4, 15, 100, 25, 20, 'Dragon Crown', 'Artifact', 0),
	(9, 2, 7, 20, 10, 0, 'Werewolf Claw', 'Weapon', 0),
	(10, 3, 10, 40, 0, 18, 'Minotaur Horn', 'Artifact', 0),
	(11, 1, 9, 25, 0, 0, 'Healing Herb', 'Consumable', 1),
	(12, 2, 11, 0, 16, 6, 'Demon Edge', 'Weapon', 0),
	(13, 3, 13, 35, 8, 14, 'Lich Staff', 'Weapon', 0),
	(14, 4, 14, 60, 20, 12, 'Vampire Fang', 'Artifact', 0),
	(15, 1, 12, 10, 2, 0, 'Bat Wing', 'Material', 0),
	(16, 2, 8, 30, 6, 16, 'Troll Belt', 'Armor', 0),
	(17, 3, 3, 50, 12, 10, 'Golem Gauntlets', 'Armor', 0),
	(18, 4, 5, 80, 30, 22, 'Flame Gem', 'Artifact', 0);

-- Additional savegames
INSERT OR IGNORE INTO "savegame" ("id", "score", "player_id", "current_wave") VALUES
	(4, 2100, 4, 3),
	(5, 7350, 5, 5),
	(6, 15600, 6, 8),
	(7, 980, 7, 2),
	(8, 4200, 8, 4),
	(9, 11200, 9, 7),
	(10, 27000, 10, 11),
	(11, 640, 11, 1),
	(12, 8900, 12, 6),
	(13, 34500, 1, 12),
	(14, 5600, 2, 5),
	(15, 18000, 3, 9);

-- Additional team members
INSERT OR IGNORE INTO "team" ("id", "character_id", "savegame_id", "current_hp") VALUES
	(5, 4, 4, 150),
	(6, 5, 4, 85),
	(7, 6, 5, 100),
	(8, 7, 5, 130),
	(9, 8, 6, 95),
	(10, 9, 6, 110),
	(11, 10, 7, 140),
	(12, 11, 7, 88),
	(13, 12, 8, 115),
	(14, 1, 8, 120),
	(15, 2, 9, 90),
	(16, 3, 9, 105),
	(17, 4, 10, 150),
	(18, 5, 10, 70),
	(19, 6, 11, 100),
	(20, 7, 11, 130),
	(21, 8, 12, 95),
	(22, 9, 12, 110),
	(23, 10, 13, 140),
	(24, 11, 13, 88),
	(25, 12, 14, 115),
	(26, 1, 14, 120),
	(27, 2, 15, 75),
	(28, 3, 15, 105);

-- Additional inventory entries
INSERT OR IGNORE INTO "inventory" ("id", "item_id", "savegame_id") VALUES
	(6, 5, 4),
	(7, 6, 4),
	(8, 7, 5),
	(9, 8, 5),
	(10, 9, 6),
	(11, 10, 6),
	(12, 11, 7),
	(13, 12, 7),
	(14, 13, 8),
	(15, 14, 8),
	(16, 15, 9),
	(17, 16, 9),
	(18, 17, 10),
	(19, 18, 10),
	(20, 1, 11),
	(21, 5, 11),
	(22, 2, 12),
	(23, 6, 12),
	(24, 3, 13),
	(25, 7, 13),
	(26, 4, 13),
	(27, 8, 14),
	(28, 10, 14),
	(29, 12, 15),
	(30, 14, 15),
	(31, 16, 15);

-- Additional equipment entries
INSERT OR IGNORE INTO "equipment" ("id", "savegame_id", "character_id", "item_id") VALUES
	(4, 4, 4, 6),
	(5, 4, 5, 12),
	(6, 5, 6, 7),
	(7, 5, 7, 9),
	(8, 6, 8, 13),
	(9, 6, 9, 10),
	(10, 7, 10, 16),
	(11, 7, 11, 15),
	(12, 8, 12, 17),
	(13, 8, 1, 2),
	(14, 9, 2, 13),
	(15, 9, 3, 3),
	(16, 10, 4, 8),
	(17, 10, 5, 12),
	(18, 11, 6, 5),
	(19, 12, 8, 18),
	(20, 13, 10, 8),
	(21, 14, 12, 7),
	(22, 15, 2, 14);

-- Active monsters in savegame waves
INSERT OR IGNORE INTO "monster_in_wave" ("id", "wave_id", "savegame_id", "current_hp", "monster_id") VALUES
	(5, 4, 4, 220, 4),
	(6, 4, 4, 110, 6),
	(7, 5, 5, 180, 7),
	(8, 5, 5, 140, 2),
	(9, 6, 6, 400, 8),
	(10, 6, 6, 220, 4),
	(11, 7, 7, 150, 9),
	(12, 7, 7, 280, 10),
	(13, 8, 8, 320, 5),
	(14, 8, 8, 500, 11),
	(15, 9, 9, 90, 12),
	(16, 9, 9, 110, 6),
	(17, 10, 10, 350, 13),
	(18, 10, 10, 260, 3),
	(19, 11, 11, 240, 14),
	(20, 11, 11, 180, 7),
	(21, 12, 12, 600, 15),
	(22, 12, 12, 500, 11),
	(23, 12, 12, 320, 5),
	(24, 12, 13, 450, 15),
	(25, 11, 13, 200, 14),
	(26, 10, 14, 300, 13),
	(27, 9, 15, 80, 12),
	(28, 8, 15, 260, 5);
