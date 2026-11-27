from Item import Item

class Equipable(Item):
    def __init__(self, name: str, item_type: str, description: str, droprate: int, rarity: str, stats : dict[str,int]):
        super().__init__(name, item_type, description, droprate, rarity,stats)
        self.attack_bonus = stats.get("attack_bonus", 0)
        self.defense_bonus = stats.get("defense_bonus", 0)
    