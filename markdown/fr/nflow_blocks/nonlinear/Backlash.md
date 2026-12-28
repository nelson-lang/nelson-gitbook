# Backlash


<p align="center">
<img src="Backlash.svg" width="72"/>
</p>
Modèle un jeu avec une bande morte autour de la sortie précédente.

## 📝 Syntaxe

- Block type: Backlash

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Modèle un jeu avec une bande morte autour de la sortie précédente. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>Backlash</code> | 
| Libellé | Backlash | 

  

<b>Description</b> 

Modèle un jeu avec une bande morte autour de la sortie précédente. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>BacklashWidth</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>BacklashWidth</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Backlash | 
| Famille | Blocs non linéaires | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface la sortie mémorisée. 
- OUTPUT émet la valeur mémorisée. UPDATE ne bouge que lorsque l entrée sort de BacklashWidth / 2 autour de la valeur stockée. 
- BacklashWidth est contraint a une valeur positive ou nulle. 

<b>Équation ou règle</b> 

y follows u outside the +/- BacklashWidth/2 band 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Backlash.cpp`



## 🔗 Voir aussi

[DeadZone](../../nflow_blocks/nonlinear/DeadZone.md), [Saturate](../../nflow_blocks/nonlinear/Saturate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
