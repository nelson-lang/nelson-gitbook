# stringConstant


<p align="center">
<img src="stringConstant.svg" width="192"/>
</p>
Produit un signal chaîne constant.

## 📝 Syntaxe

- Block type: stringConstant

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit un signal chaîne constant. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>stringConstant</code> | 
| Libellé | String Constant | 

  

<b>Description</b> 

Produit le texte du paramètre String sous forme de signal chaîne. Une valeur écrite entre guillemets doubles ou simples désigne son contenu. 

<b>Ports</b> 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal chaîne contenant le paramètre String. | right | x=100, y=30 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>String</code> | Hello | Texte du signal de sortie. | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>String</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | stringConstant | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 60 | 
| Phases | OUTPUT | 
| Traversée directe | non | 
| État ou historique interne | aucun | 
| Type de données signaux | chaîne | 

 

<b>Algorithmes</b> 

- Bloc source : la sortie est écrite pendant la phase OUTPUT. 
- La chaîne vide est une valeur valide. 

<b>Équation ou règle</b> 
$$y = \text{String}$$
 

<b>Capacités et limites</b> 

Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 Voir aussi

[stringCompare](../../nflow_blocks/string/stringCompare.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
