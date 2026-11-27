from Entity import Entity
from Item import Item
from typing import List

class Character(Entity):
    def __init__(self, name: str, hp: int, max_hp, stats: dict = None, equipement: List[Item] = None, attack: int = None, defense: int = None):
        stats = stats or {}
        super().__init__(
            name,
            hp,
            stats.get("defense", defense),
            stats.get("attack", attack),
        )
        self.max_hp = max_hp
        self.equipement = equipement if equipement is not None else []

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "max_hp": self.max_hp,
            "defense": self.defense,
            "attack": self.attack,
            "equipement": [item.name for item in self.equipement]
        }

    def list_equipement(self):
        return [item.name for item in self.equipement]
    
    def attack(self, target: "Entity"):
        total_attack = super().attack(target)
        for item in self.equipement:
            total_attack += item.stats.get("attack",0)
        return total_attack

    def defense(self):
        total_defense = super().defense()
        for item in self.equipement:
            total_defense += item.stats.get("defence",0)
        return total_defense
    

    def EquipItem(self, item):
        item_equipe_ou_pas = self.GetEquipment(item.item_type)
        if item_equipe_ou_pas is not None:
            self.UnequipItem(item_equipe_ou_pas)
        self.equipement.append(item)
        
            
    def UnequipItem(self, item: "Item"):
        if item in self.equipement:
            self.equipement.remove(item)

    def IsSlotAvailable(self, item: "Item") -> bool:
        if len(self.equipement) < 4 or item not in self.equipement:  # Assuming a maximum of 4 items can be equipped not the same type of item can be equipped at the same time
            return True
        return False  # Placeholder implementation

    def getequipement(self) -> List[Item]:
        return self.equipement

    def projectdamage(self, target: "Entity") -> int:
        damage = self.attack(target)
        return max(0, damage)

    def Playturn(self, target: "Entity"):
        return self.attack(target)
