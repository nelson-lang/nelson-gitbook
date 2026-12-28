# stringCompare


<p align="center">
<img src="stringCompare.svg" width="192"/>
</p>
Compare deux signaux chaîne.

## 📝 Syntaxe

- Block type: stringCompare

## 📥 Argument d'entrée

- input ports - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Compare deux signaux chaîne. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs chaîne | 
| Type | <code>stringCompare</code> | 
| Libellé | String Compare | 

  

<b>Description</b> 

Produit vrai (1) quand les deux chaînes d entrée sont égales, sinon faux (0). CaseSensitive à false ignore la casse ; NumCharacters supérieur à 0 ne compare que les NumCharacters premiers caractères. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Premier signal chaîne. | left | x=0, y=27 | 
| Port\_2 | Second signal chaîne. | left | x=0, y=53 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Résultat booléen de la comparaison. | right | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>CaseSensitive</code> | true | Quand vrai (défaut), la casse compte. | 
| <code>NumCharacters</code> | 0 | 0 compare les chaînes entières ; N supérieur à 0 compare les N premiers caractères. | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>CaseSensitive</code> 
- <code>NumCharacters</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | stringCompare | 
| Famille | Blocs chaîne | 
| Taille graphique | 100 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | aucun | 
| Type de données signaux | entrées chaîne, sortie booléenne | 

 

<b>Algorithmes</b> 

- Bloc algébrique à traversée directe. 
- Une entrée connectée qui n est pas un signal chaîne arrête la simulation avec un diagnostic. 

<b>Équation ou règle</b> 
$$y = (u_1 = u_2)$$
 

<b>Capacités et limites</b> 

Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 Voir aussi

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
