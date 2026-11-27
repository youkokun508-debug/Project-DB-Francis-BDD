class Item:
    def __init__(self, name: str, item_type: str, description: str, drop_rate: int, rarity: str, stats : dict[str,int]):
        self.name = name
        self.item_type = item_type
        self.description = description
        self.drop_rate = drop_rate
        self.rarity = rarity
        self.stats = stats
    def __dict__(self):
        return {
            "name": self.name,
            "item_type": self.item_type,
            "description": self.description,
            "drop_rate": self.drop_rate,
            "rarity": self.rarity,
            "stats": self.stats
        }

    def __str__(self):
        return (
            f"{self.name} ({self.rarity} {self.item_type}) - {self.description} "
            f"[drop rate: {self.drop_rate}, stats: {self.stats}]"
        )
