"""Couche d'accès aux données MongoDB (DTO + requêtes).

Les classes de ce fichier représentent les documents stockés en base.
Les classes de jeu (game_classes.py) sont construites à partir de ces DTO.
"""
from dataclasses import dataclass
from typing import Dict, List, Any, Optional, TYPE_CHECKING

if TYPE_CHECKING:
    from game_classes import Enemy, Equipable, Consumable


@dataclass
class CharacterDB:
    name: str
    hp: int
    defense: int
    attack: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "CharacterDB":
        print("coucou")
        return cls(
            name=data[0],
            hp=data[1],
            defense=data[2],
            attack=data[3]
        )

    @classmethod
    def find_by_name(cls, db, name: str) -> Optional["CharacterDB"]:
        result = db.execute("SELECT name, hp, DEF, ATT FROM personnage WHERE name = ?", (name,)).fetchone()
        return cls.from_dict(result) if result else None

    @classmethod
    def find_all(cls, db) -> List["CharacterDB"]:
        print("cherchage des perso")
        #retourner tous les personnages de la base de donnéesen list 
        return [cls.from_dict(result) for result in db.execute("SELECT name, HP, DEF, ATT FROM personnage").fetchall()]

@dataclass
class MonsterDB:
    name: str
    hp: int
    defense: int
    attack: int
    dropable: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack,
            "dropable": [item.name for item in self.dropable]
        }

    @classmethod
    def from_dict(cls, db, data: Dict) -> "MonsterDB":
        return cls(
            name=data["0"],
            hp=data["1"],
            defense=data["2"],
            attack=data["3"],
            dropable=[Item.get_from_name(db, item_name) for item_name in data.get("4", [])]
        )

    @classmethod
    def find_all(cls, db) -> List["MonsterDB"]:
        return [cls.from_dict(db, result) for result in db.execute("SELECT name, HP, DEF, ATT, dropable FROM monstre").fetchall()]

    @classmethod
    def find_by_name(cls, db, name: str) -> Optional["MonsterDB"]:
        result = db.execute("SELECT name, HP, DEF, ATT, dropable FROM monstre WHERE name = ?", (name,)).fetchone()
        return cls.from_dict(db, result) if result else None

    def to_enemy(self, db, difficulty: "Difficulty") -> "Enemy":
        """Construit un ennemi de jeu avec les multiplicateurs du lap appliqués."""
        from game_classes import Enemy

        hp = int(self.hp * difficulty.health_multiplier)
        return Enemy(
            name=self.name,
            hp=hp,
            max_hp=hp,
            attack=int(self.attack * difficulty.attack_multiplier),
            defense=int(self.defense * difficulty.defense_multiplier),
            dropables=[item.to_game_item(db, difficulty.item_multiplier)
                       for item in self.dropable]
        )


@dataclass
class ScoreDB:
    player_name: str
    score: int

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "ScoreDB":
        return cls(player_name=data["0"], score=data["1"])

    @classmethod
    def get_leaderboard(cls, db, limit: int = 10) -> List["ScoreDB"]:
        results = db.execute("SELECT j.pseudo, score FROM scores s JOIN joueur j ON j.id = s.id_joueur ORDER BY score DESC LIMIT ?", (limit,)).fetchall()
        return [cls.from_dict(result) for result in results]

    def save(self, db) -> None:
        db.execute("INSERT OR REPLACE INTO scores (id_joueur, score) VALUES ((SELECT id FROM joueur WHERE pseudo = ?), ?)", (self.player_name, self.score))
        db.commit()


@dataclass
class CharacterSaveDB:
    name: str
    hp: int
    equipement: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "equipement": [item.name for item in self.equipement]
        }

    @classmethod
    def from_dict(cls, db, data: Dict[str, Any]) -> "CharacterSaveDB":
        return cls(
            name=data["0"],
            hp=data["1"],
            equipement=[Item.get_from_name(db, item_name)
                        for item_name in data.get("2", [])]
        )


@dataclass
class MonsterSaveDB:
    name: str
    hp: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "MonsterSaveDB":
        return cls(name=data["0"], hp=data["1"])


@dataclass
class SaveDB:
    player_name: str
    score: int
    equipe: List[CharacterSaveDB]
    monsters: List[MonsterSaveDB]
    inventaire: List["Item"]
    vague_actuelle: int = 1

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score,
            "vague_actuelle": self.vague_actuelle,
            "equipe": [char.__dict__() for char in self.equipe],
            "monsters": [mon.__dict__() for mon in self.monsters],
            "inventaire": [item.name for item in self.inventaire]
        }

    @classmethod
    def from_dict(cls, db, data: Dict[str, Any]) -> "SaveDB":
        return cls(
            player_name=data["0"],
            score=data.get("1", 0),
            vague_actuelle=data.get("2", 1),
            equipe=[CharacterSaveDB.from_dict(db, char)
                    for char in data.get("3", [])],
            monsters=[MonsterSaveDB.from_dict(mon)
                      for mon in data.get("4", [])],
            inventaire=[Item.get_from_name(db, item_name)
                        for item_name in data.get("5", [])]
        )

    @classmethod
    def find_all(cls, db) -> List["SaveDB"]:
        return [cls.from_dict(db, result)
                for result in db.execute("SELECT j.pseudo, s.score, s.vague_actuelle FROM saves s JOIN joueur j ON j.id = s.id_joueur ORDER BY j.pseudo").fetchall()]

    @classmethod
    def find_by_player(cls, db, player_name: str) -> Optional["SaveDB"]:
        result = db.execute("SELECT j.pseudo, s.score, s.vague_actuelle FROM saves s JOIN joueur j ON j.id = s.id_joueur WHERE j.pseudo = ?", (player_name,)).fetchone()
        return cls.from_dict(db, result) if result else None

    def save(self, db) -> None:
        # Une seule sauvegarde par joueur : on écrase l'ancienne
        db.execute("INSERT OR REPLACE INTO saves (id_joueur, score, vague_actuelle) VALUES ((SELECT id FROM joueur WHERE pseudo = ?), ?, ?)", (self.player_name, self.score, self.vague_actuelle))
        db.commit()

    @classmethod
    def delete(cls, db, player_name: str) -> None:
        db.execute("DELETE FROM saves WHERE id_joueur = (SELECT id FROM joueur WHERE pseudo = ?)", (player_name,))
        db.commit()


@dataclass
class Item:
    name: str
    item_type: str
    rarity: str
    effect: Dict[str, int]
    consumable: bool

    def __dict__(self):
        return {
            "name": self.name,
            "item_type": self.item_type,
            "rarity": self.rarity,
            "effect": self.effect,
            "consumable": self.consumable
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "Item":
        return cls(
            name=data["0"],
            item_type=data["1"],
            rarity=data["2"],
            effect=data["3"],
            consumable=data["4"]
        )

    @classmethod
    def get_drop_rate(cls, db, rarity: str) -> float:
        rarity_record = db.execute("SELECT drop_rate FROM rarete WHERE name = ?", (rarity,)).fetchone()
        if rarity_record is None:
            raise ValueError(f"Rareté inconnue : {rarity}")
        return float(rarity_record[0])

    @classmethod
    def get_from_name(cls, db, name: str) -> "Item":
        item_data = db.execute("SELECT nom, type, rarete, HP, DEF, ATT, consumable FROM objet WHERE name = ?", (name,)).fetchone()
        if item_data is None:
            raise ValueError(f"Item inconnu : {name}")
        return cls.from_dict({
            "name": item_data[0],
            "item_type": item_data[1],
            "rarity": item_data[2],
            "effect": item_data[3],
            "consumable": item_data[4]
        })

    def to_game_item(self, db, item_multiplier: float = 1.0) -> "Equipable | Consumable":
        from game_classes import Consumable, Equipable

        item_class = Consumable if self.consumable else Equipable
        drop_rate = min(1.0, Item.get_drop_rate(
            db, self.rarity) * item_multiplier)
        return item_class(
            name=self.name,
            item_type=self.item_type,
            stats=dict(self.effect),
            drop_rate=drop_rate,
            rarity=self.rarity
        )


@dataclass
class VagueDB:
    start_number: int
    end_number: int
    monsters: List[MonsterDB]

    def __dict__(self):
        return {
            "start_number": self.start_number,
            "end_number": self.end_number,
            "monsters": [mon.__dict__() for mon in self.monsters]
        }

    @classmethod
    def find_wave_number(cls, db, vague_actuelle: int) -> int:
        """Ramène le numéro de vague dans [1, max_wave] (les vagues bouclent à chaque lap)."""
        max_wave = cls._get_max_wave(db)
        return (vague_actuelle - 1) % max_wave + 1

    @classmethod
    def get_lap(cls, db, vague_actuelle: int) -> int:
        return (vague_actuelle - 1) // cls._get_max_wave(db) + 1

    @classmethod
    def get_wave(cls, db, vague_bornee: int) -> Dict[str, Any]:
        wave = db.execute("SELECT start_number, end_number, monsters FROM vagues WHERE start_number <= ? AND end_number >= ?", (vague_bornee, vague_bornee)).fetchone()
        if wave is None:
            raise ValueError(f"Aucune vague trouvée pour le numéro {vague_bornee}")
        return {
            "start_number": wave[0],
            "end_number": wave[1],
            "monsters": wave[2]
        }

    @classmethod
    def get_enemies(cls, db, vague_bornee: int, lap: int) -> List["Enemy"]:
        wave = cls.get_wave(db, vague_bornee)
        difficulty = Difficulty.get_difficulty(db, lap)
        possible_monsters = [MonsterDB.from_dict(db, mon)
                             for mon in wave.get("monsters", [])]
        return [mon.to_enemy(db, difficulty) for mon in possible_monsters]

    @classmethod
    def _get_max_wave(cls, db) -> int:
        max_wave_record = db.execute("SELECT end_vague FROM vague ORDER BY end_vague DESC LIMIT 1").fetchone()
        if max_wave_record is None:
            raise ValueError(
                "Impossible de déterminer le nombre maximum de vagues")
        return max_wave_record[0]


@dataclass
class Difficulty:
    lap: int
    health_multiplier: float
    attack_multiplier: float
    defense_multiplier: float
    item_multiplier: float

    def __dict__(self):
        return {
            "lap": self.lap,
            "health_multiplier": self.health_multiplier,
            "attack_multiplier": self.attack_multiplier,
            "defense_multiplier": self.defense_multiplier,
            "item_multiplier": self.item_multiplier
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "Difficulty":
        return cls(
            lap=data["lap"],
            health_multiplier=data["health_multiplier"],
            attack_multiplier=data["attack_multiplier"],
            defense_multiplier=data["defense_multiplier"],
            item_multiplier=data["item_multiplier"]
        )

    @classmethod
    def get_difficulty(cls, db, lap: int) -> "Difficulty":
        diff_record = db.execute("SELECT lap, health_multiplier, attack_multiplier, defense_multiplier, item_multiplier FROM difficulty WHERE lap = ?", (lap,)).fetchone()
        if diff_record is None:
            # Au-delà du dernier lap défini, on garde la difficulté maximale
            diff_record = db.execute("SELECT lap, health_multiplier, attack_multiplier, defense_multiplier, item_multiplier FROM difficulty ORDER BY lap DESC LIMIT 1").fetchone()
        if diff_record is None:
            raise ValueError(
                f"Impossible de trouver la difficulté pour le LAP {lap}")
        return cls.from_dict({
            "lap": diff_record[0],
            "health_multiplier": diff_record[1],
            "attack_multiplier": diff_record[2],
            "defense_multiplier": diff_record[3],
            "item_multiplier": diff_record[4]
        })


@dataclass
class Rarity:
    name: str
    drop_rate: float

    def __dict__(self):
        return {
            "name": self.name,
            "drop_rate": self.drop_rate
        }
