# sql BDD  documentation
## Summary

- [Introduction](#introduction)
- [Database Type](#database-type)
- [Table Structure](#table-structure)
	- [monstre](#monstre)
	- [vague](#vague)
	- [vague_monstre](#vague_monstre)
	- [rareté](#rareté)
	- [personnage](#personnage)
	- [OBJECT](#object)
	- [team](#team)
	- [save](#save)
	- [inventaire](#inventaire)
	- [monstre_vivian_vague](#monstre_vivian_vague)
	- [joueur](#joueur)
	- [equipement](#equipement)
	- [difficulté](#difficulté)
- [Relationships](#relationships)
- [Database Diagram](#database-diagram)

## Introduction

## Database type

- **Database system:** SQLite
## Table structure

### monstre

| Name    | Type         | Settings                       | References                                                                            | Note |
| ------- | ------------ | ------------------------------ | ------------------------------------------------------------------------------------- | ---- |
| **id**  | INTEGER      | 🔑 PK, not null, autoincrement | fk_monstre_id_vague_monstre, fk_monstre_id_OBJECT, fk_monstre_id_monstre_vivian_vague |      |
| **HP**  | INTEGER      | null                           |                                                                                       |      |
| **Att** | INTEGER      | null                           |                                                                                       |      |
| **DEF** | INTEGER      | null                           |                                                                                       |      |
| **nom** | VARCHAR(255) | null                           |                                                                                       |      | 


### vague

| Name      | Type    | Settings                       | References                | Note |
| --------- | ------- | ------------------------------ | ------------------------- | ---- |
| **id**    | INTEGER | 🔑 PK, not null, autoincrement | fk_vague_id_vague_monstre |      |
| **vague** | INTEGER | null                           |                           |      | 


### vague_monstre

| Name           | Type    | Settings                       | References | Note |
| -------------- | ------- | ------------------------------ | ---------- | ---- |
| **id**         | INTEGER | 🔑 PK, not null, autoincrement |            |      |
| **id_monstre** | INTEGER | null                           |            |      |
| **id_vague**   | INTEGER | null                           |            |      | 


### rareté

| Name          | Type         | Settings                       | References          | Note |
| ------------- | ------------ | ------------------------------ | ------------------- | ---- |
| **id**        | INTEGER      | 🔑 PK, not null, autoincrement | fk_rareté_id_OBJECT |      |
| **nom**       | VARCHAR(255) | null                           |                     |      |
| **drop_rate** | REAL         | null                           |                     |      | 


### personnage

| Name    | Type         | Settings                       | References            | Note |
| ------- | ------------ | ------------------------------ | --------------------- | ---- |
| **id**  | INTEGER      | 🔑 PK, not null, autoincrement | fk_personnage_id_team |      |
| **HP**  | INTEGER      | null                           |                       |      |
| **ATT** | INTEGER      | null                           |                       |      |
| **DEF** | INTEGER      | null                           |                       |      |
| **nom** | VARCHAR(255) | null                           |                       |      | 


### OBJECT

| Name           | Type         | Settings                       | References                                       | Note |
| -------------- | ------------ | ------------------------------ | ------------------------------------------------ | ---- |
| **id**         | INTEGER      | 🔑 PK, not null, autoincrement | fk_OBJECT_id_inventaire, fk_OBJECT_id_equipement |      |
| **id_rareté**  | INTEGER      | null                           |                                                  |      |
| **id_monstre** | INTEGER      | null                           |                                                  |      |
| **HP**         | INTEGER      | null                           |                                                  |      |
| **ATT**        | INTEGER      | null                           |                                                  |      |
| **DEF**        | INTEGER      | null                           |                                                  |      |
| **nom**        | VARCHAR(255) | null                           |                                                  |      |
| **type**       | VARCHAR(255) | null                           |                                                  |      |
| **consomable** | BOOLEAN      | null                           |                                                  |      | 


### team

| Name              | Type    | Settings                       | References           | Note |
| ----------------- | ------- | ------------------------------ | -------------------- | ---- |
| **id**            | INTEGER | 🔑 PK, not null, autoincrement |                      |      |
| **id_personnage** | INTEGER | null                           |                      |      |
| **id_save**       | INTEGER | null                           | fk_team_id_save_save |      |
| **hp_actuel**     | INTEGER | null                           |                      |      | 


### save

| Name             | Type    | Settings                       | References                                   | Note |
| ---------------- | ------- | ------------------------------ | -------------------------------------------- | ---- |
| **id**           | INTEGER | 🔑 PK, not null, autoincrement | fk_save_id_inventaire, fk_save_id_equipement |      |
| **score**        | INTEGER | null                           |                                              |      |
| **id_joueur**    | INTEGER | null                           |                                              |      |
| **vague_actuel** | INTEGER | null                           |                                              |      | 


### inventaire

| Name          | Type    | Settings                       | References | Note |
| ------------- | ------- | ------------------------------ | ---------- | ---- |
| **id**        | INTEGER | 🔑 PK, not null, autoincrement |            |      |
| **id_object** | INTEGER | null                           |            |      |
| **id_save**   | INTEGER | null                           |            |      | 


### monstre_vivian_vague

| Name           | Type    | Settings                       | References                             | Note |
| -------------- | ------- | ------------------------------ | -------------------------------------- | ---- |
| **id**         | INTEGER | 🔑 PK, not null, autoincrement |                                        |      |
| **id_vague**   | INTEGER | null                           | fk_monstre_vivian_vague_id_vague_vague |      |
| **id_save**    | INTEGER | null                           | fk_monstre_vivian_vague_id_save_save   |      |
| **hp_actuel**  | INTEGER | null                           |                                        |      |
| **id_monstre** | INTEGER | null                           |                                        |      | 


### joueur

| Name       | Type         | Settings                       | References        | Note |
| ---------- | ------------ | ------------------------------ | ----------------- | ---- |
| **id**     | INTEGER      | 🔑 PK, not null, autoincrement | fk_joueur_id_save |      |
| **pseudo** | VARCHAR(255) | null                           |                   |      | 


### equipement

| Name              | Type    | Settings                       | References                             | Note |
| ----------------- | ------- | ------------------------------ | -------------------------------------- | ---- |
| **id**            | INTEGER | 🔑 PK, not null, autoincrement |                                        |      |
| **id_save**       | INTEGER | null                           |                                        |      |
| **id_personnage** | INTEGER | null                           | fk_equipement_id_personnage_personnage |      |
| **id_object**     | INTEGER | null                           |                                        |      | 


### difficulté

| Name           | Type    | Settings                       | References | Note |
| -------------- | ------- | ------------------------------ | ---------- | ---- |
| **id**         | INTEGER | 🔑 PK, not null, autoincrement |            |      |
| **Lap**        | INTEGER | null                           |            |      |
| **multi_hp**   | INTEGER | null                           |            |      |
| **multi_att**  | INTEGER | null                           |            |      |
| **multi_def**  | INTEGER | null                           |            |      |
| **multi_drop** | INTEGER | null                           |            |      | 


## Relationships

- **monstre to vague_monstre**: one_to_many
- **vague to vague_monstre**: one_to_many
- **monstre to OBJECT**: one_to_many
- **rareté to OBJECT**: one_to_many
- **personnage to team**: one_to_many
- **team to save**: many_to_one
- **save to inventaire**: one_to_many
- **OBJECT to inventaire**: one_to_many
- **monstre_vivian_vague to save**: many_to_one
- **monstre_vivian_vague to vague**: many_to_one
- **joueur to save**: one_to_many
- **equipement to personnage**: many_to_one
- **OBJECT to equipement**: one_to_many
- **monstre to monstre_vivian_vague**: one_to_many
- **save to equipement**: one_to_many

## Database Diagram

```mermaid
erDiagram
	monstre ||--o{ vague_monstre : references
	vague ||--o{ vague_monstre : references
	monstre ||--o{ OBJECT : references
	rareté ||--o{ OBJECT : references
	personnage ||--o{ team : references
	team }o--|| save : references
	save ||--o{ inventaire : references
	OBJECT ||--o{ inventaire : references
	monstre_vivian_vague }o--|| save : references
	monstre_vivian_vague }o--|| vague : references
	joueur ||--o{ save : references
	equipement }o--|| personnage : references
	OBJECT ||--o{ equipement : references
	monstre ||--o{ monstre_vivian_vague : references
	save ||--o{ equipement : references

	monstre {
		INTEGER id
		INTEGER HP
		INTEGER Att
		INTEGER DEF
		VARCHAR(255) nom
	}

	vague {
		INTEGER id
		INTEGER vague
	}

	vague_monstre {
		INTEGER id
		INTEGER id_monstre
		INTEGER id_vague
	}

	rareté {
		INTEGER id
		VARCHAR(255) nom
		REAL drop_rate
	}

	personnage {
		INTEGER id
		INTEGER HP
		INTEGER ATT
		INTEGER DEF
		VARCHAR(255) nom
	}

	OBJECT {
		INTEGER id
		INTEGER id_rareté
		INTEGER id_monstre
		INTEGER HP
		INTEGER ATT
		INTEGER DEF
		VARCHAR(255) nom
		VARCHAR(255) type
		BOOLEAN consomable
	}

	team {
		INTEGER id
		INTEGER id_personnage
		INTEGER id_save
		INTEGER hp_actuel
	}

	save {
		INTEGER id
		INTEGER score
		INTEGER id_joueur
		INTEGER vague_actuel
	}

	inventaire {
		INTEGER id
		INTEGER id_object
		INTEGER id_save
	}

	monstre_vivian_vague {
		INTEGER id
		INTEGER id_vague
		INTEGER id_save
		INTEGER hp_actuel
		INTEGER id_monstre
	}

	joueur {
		INTEGER id
		VARCHAR(255) pseudo
	}

	equipement {
		INTEGER id
		INTEGER id_save
		INTEGER id_personnage
		INTEGER id_object
	}

	difficulté {
		INTEGER id
		INTEGER Lap
		INTEGER multi_hp
		INTEGER multi_att
		INTEGER multi_def
		INTEGER multi_drop
	}
```