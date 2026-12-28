# stringLength


<p align="center">
<img src="stringLength.svg" width="192"/>
</p>
Produit la longueur d un signal chaîne.

## 📝 Syntaxe

- Block type: stringLength

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit la longueur d un signal chaîne. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>stringLength</code> | 
| Libellé | String Length | 

  

<b>Description</b> 

Produit le nombre de caractères de la chaîne d entrée sous forme de signal int32. La longueur compte les octets du texte UTF-8. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal chaîne. | left | x=0, y=30 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Longueur int32. | right | x=100, y=30 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | stringLength | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | aucun | 
| Type de données signaux | entrée chaîne, sortie int32 | 

 

<b>Algorithmes</b> 

- Bloc algébrique à traversée directe. 

<b>Équation ou règle</b> 
$$y = \operatorname{length}(u)$$
 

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
