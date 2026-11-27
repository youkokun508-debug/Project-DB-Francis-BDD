from typing import Any
from Item import Item


class consumable(Item):
    def __init__(self, name, description, drop_rate, rarity, item_type, stats):
        super().__init__(name, item_type,description, drop_rate, rarity, stats)

    def to_dict(self):
        return vars(self).copy()

    def use(self, target: Any):
        for stat, value in self.effect.items():
            if stat == "hp":
                target.heal(value)


