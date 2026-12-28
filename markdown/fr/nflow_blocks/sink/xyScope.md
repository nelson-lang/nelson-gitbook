# xyScope


<p align="center">
<img src="xyScope.svg" width="72"/>
</p>
Stocke des paires X/Y pour affichage.

## 📝 Syntaxe

- Block type: xyScope

## 📥 Argument d'entrée

- input ports - 2 port(s) d entrée déclare(s).

## 📄 Description


Stocke des paires X/Y pour affichage. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>xyScope</code> | 
| Libellé | XY Scope | 

  

<b>Description</b> 

Stocke des paires X/Y pour affichage. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=50 | 
| Port\_2 | Signal numérique lu par le bloc. | left | x=0, y=110 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>XMin</code> |  | 
| <code>XMax</code> |  | 
| <code>YMin</code> |  | 
| <code>YMax</code> |  | 
| <code>width</code> | 220 | 
| <code>height</code> | 160 | 
| <code>ShowTickLabels</code> | false | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>XMin</code> 
- <code>XMax</code> 
- <code>YMin</code> 
- <code>YMax</code> 
- <code>width</code> 
- <code>height</code> 
- <code>ShowTickLabels</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | xyScope | 
| Famille | Blocs puits | 
| Taille graphique | 220 x 160 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface xSeries et ySeries. 
- AFTER\_STEP ajoute l entrée 1 a xSeries et l entrée 2 a ySeries; les entrées absentes ajoutent NaN. 
- Le bloc n a pas de sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/xyScope.cpp`



## 🔗 Voir aussi

[Scope](../../nflow_blocks/sink/Scope.md), [xyzScope](../../nflow_blocks/sink/xyzScope.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
