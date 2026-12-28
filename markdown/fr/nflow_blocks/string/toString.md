# toString


<p align="center">
<img src="toString.svg" width="192"/>
</p>
Convertit un nombre en signal chaîne.

## 📝 Syntaxe

- Block type: toString

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Convertit un nombre en signal chaîne. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>toString</code> | 
| Libellé | To String | 

  

<b>Description</b> 

Met en forme son entrée numérique avec le paramètre Format et produit le texte sous forme de signal chaîne. Une entrée booléenne devient true ou false. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique. | left | x=0, y=30 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal chaîne. | right | x=100, y=30 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>Format</code> | %g | Format contenant exactement une conversion numérique (%d, %i, %u, %x, %X, %o, %f, %e, %g et leurs formes majuscules, avec drapeaux, largeur et précision). Défaut %g. | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Format</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | toString | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | aucun | 
| Type de données signaux | entrée numérique, sortie chaîne | 

 

<b>Algorithmes</b> 

- Bloc algébrique à traversée directe. 
- Un Format invalide arrête la simulation à l initialisation avec un diagnostic. 
- Les conversions entières arrondissent la valeur à l entier le plus proche. 

<b>Équation ou règle</b> 
$$y = \operatorname{sprintf}(\text{Format},\,u)$$
 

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
