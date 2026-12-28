# stringConcatenate


<p align="center">
<img src="stringConcatenate.svg" width="192"/>
</p>
Concatène des signaux chaîne.

## 📝 Syntaxe

- Block type: stringConcatenate

## 📥 Argument d'entrée

- input ports - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Concatène des signaux chaîne. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>stringConcatenate</code> | 
| Libellé | String Concatenate | 

  

<b>Description</b> 

Produit la concaténation de ses chaînes d entrée, dans l ordre des ports. Le paramètre Inputs fixe le nombre de ports d entrée. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Premier signal chaîne. | left | x=0, y=27 | 
| Port\_2 | Second signal chaîne. | left | x=0, y=53 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal chaîne concaténé. | right | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>Inputs</code> | 2 | Nombre de ports d entrée (défaut 2). | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Inputs</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | stringConcatenate | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | aucun | 
| Type de données signaux | chaîne | 

 

<b>Algorithmes</b> 

- Bloc algébrique à traversée directe. 
- Une entrée non connectée apporte la chaîne vide. 

<b>Équation ou règle</b> 
$$y = u_1 \Vert u_2 \Vert \dots \Vert u_n$$
 

<b>Capacités et limites</b> 

Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 Voir aussi

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringCompare](../../nflow_blocks/string/stringCompare.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
