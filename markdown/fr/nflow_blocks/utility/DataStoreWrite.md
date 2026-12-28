# DataStoreWrite


<p align="center">
<img src="DataStoreWrite.svg" width="72"/>
</p>
Écrit son entrée dans la mémoire de données nommée.

## 📝 Syntaxe

- Type de bloc : DataStoreWrite

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - Aucun port de sortie (ce bloc n en a aucun).

## 📄 Description


Écrit son entrée dans la mémoire de données nommée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>DataStoreWrite</code> | 
| Libellé | Data Store Write | 

  

<b>Description</b> 

Écrit la valeur d'entrée dans la mémoire <code>DataStoreName</code> : le <code>DataStoreMemory</code> de ce nom le plus proche, dans le niveau du bloc ou dans un niveau au-dessus. L'absence de mémoire est une erreur (<code>dataStoreNotFound</code>). L'entrée remplace toute la mémoire et doit avoir sa largeur ; une autre largeur est une erreur à l'initialisation (<code>dataStoreWidth</code>). 

Toutes les écritures de la mémoire s'exécutent avant toutes ses lectures dans le même pas : un <code>DataStoreRead</code> renvoie la valeur écrite dans ce pas. Une entrée, aucune sortie. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=30 | 

 

Ce bloc n'a aucun port de sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>DataStoreName</code> | A | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DataStoreWrite | 
| Famille | Utilitaires | 
| Taille rendue | 70 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT : vérifie la largeur de l'entrée par rapport à la mémoire. 
- ALGEBRAIC : store[mémoire] = u, avant toutes les lectures de cette mémoire. 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust (écrit le champ d'état de sa mémoire). 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Exemple

Voir l'exemple DataStoreMemory, qui cable une rampe à travers un Write.

```matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
```


## 🔗 Voir aussi

[DataStoreMemory](../../nflow_blocks/utility/DataStoreMemory.md), [DataStoreRead](../../nflow_blocks/utility/DataStoreRead.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | mémoire la plus proche en remontant la hiérarchie, l'absence de mémoire et une largeur différente sont des erreurs, mémoires vectorielles |

<!--
## 👤 Auteur

Allan CORNET
-->
