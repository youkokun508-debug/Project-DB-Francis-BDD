from player import Player
from Vague import Vague
from Enemy import Enemy
from equipable import Equipable
from Character import Character
from consumable import consumable



class Game:
    def __init__(self, player: "Player", mongo_client: "MongoClient", vague: "Vague"):
        self.player = player
        self.mongo_client = mongo_client
        self.vague = vague

    def save_game(self):
        self.mongo_client.save_game(self.player.to_dict(),
                    self.vague.to_dict(),                    equpe=[monster.to_dict() for monster in self.player.equipe],
                    monsters=[monster.to_dict() for monster in self.vague.enemies],
                    inventaire=[item.to_dict() for item in self.player.inventory],
                    score=self.player.score )
        
    def LoadGame(self):
        gestionnaire = self.mongo_client.load_game()
        self.player = Player(**gestionnaire['player'])
        self.vague = Vague(**gestionnaire['vague'])
        self.player.equipe = [Enemy(**monster) for monster in gestionnaire['equpe']]
        self.vague.enemies = [Enemy(**monster) for monster in gestionnaire['monsters']]
        self.player.inventory = [equipable(**item) for item in gestionnaire['inventaire']]

    def lancer_jeu(self, db):
        joueur = self.joueur.create_joueur()
        
        while True:
            self.player.createteam()
            waves = self.vague.lancer_vague()
            joueur.vague = self.vague.vague_actuelle()
            afficher_score(joueur)
            afficher_leaderboard_joueur(db, joueur.to_db_score())
            if not replay():
                break
        enregistrer_score(db, joueur.to_db_score())
        
        

    def ShowLeaderboard(self):
        leaderboard = self.mongo_client.get_leaderboard()
        for entry in leaderboard:
            print(f"Player: {entry['player_name']}, Score: {entry['score']}")

        
    def Exit(self):
        self.mongo_client.close()
