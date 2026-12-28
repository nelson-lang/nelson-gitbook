# stringToDouble


<p align="center">
<img src="stringToDouble.svg" width="192"/>
</p>
Convertit un signal chaîne en double.

## 📝 Syntaxe

- Block type: stringToDouble

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Convertit un signal chaîne en double. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>stringToDouble</code> | 
| Libellé | String to Double | 

  

<b>Description</b> 

Interprète le texte d entrée comme un nombre décimal et le produit sous forme de double. Les espaces de début et de fin sont ignorés ; Inf, -Inf et NaN sont reconnus. Un texte qui n est pas un nombre donne NaN. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal chaîne. | left | x=0, y=30 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Valeur double. | right | x=100, y=30 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | stringToDouble | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | aucun | 
| Type de données signaux | entrée chaîne, sortie double | 

 

<b>Algorithmes</b> 

- Bloc algébrique à traversée directe. 

<b>Équation ou règle</b> 
$$y = \operatorname{str2double}(u)$$
 

<b>Capacités et limites</b> 

Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 Voir aussi

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringCompare](../../nflow_blocks/string/stringCompare.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
