# DataStoreRead


<p align="center">
<img src="DataStoreRead.svg" width="72"/>
</p>
Sort la valeur de la mémoire de données nommée.

## 📝 Syntaxe

- Type de bloc : DataStoreRead

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort la valeur de la mémoire de données nommée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>DataStoreRead</code> | 
| Libellé | Data Store Read | 

  

<b>Description</b> 

Sort la valeur courante de la mémoire <code>DataStoreName</code> : le <code>DataStoreMemory</code> de ce nom le plus proche, dans le niveau du bloc ou dans un niveau au-dessus. L'absence de mémoire est une erreur (<code>dataStoreNotFound</code>). La sortie a la largeur de la mémoire (scalaire ou vecteur). 

Toutes les écritures de la mémoire s'exécutent avant toutes ses lectures dans le même pas : la lecture renvoie la valeur écrite dans ce pas. Aucune entrée, une sortie. 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=70, y=30 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>DataStoreName</code> | A | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DataStoreRead | 
| Famille | Utilitaires | 
| Taille rendue | 70 x 60 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = store[mémoire], après toutes les écritures de cette mémoire. 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust (lit le champ d'état de sa mémoire). 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Exemple

Voir l'exemple DataStoreMemory, qui relit 'M' vers un scope.

```matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
```


## 🔗 Voir aussi

[DataStoreMemory](../../nflow_blocks/utility/DataStoreMemory.md), [DataStoreWrite](../../nflow_blocks/utility/DataStoreWrite.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | mémoire la plus proche en remontant la hiérarchie, l'absence de mémoire est une erreur, mémoires vectorielles |

<!--
## 👤 Auteur

Allan CORNET
-->
