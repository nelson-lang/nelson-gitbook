# Polar2Cart


<p align="center">
<img src="Polar2Cart.svg" width="72"/>
</p>
Convertit des coordonnées polaires en coordonnées cartésiennes.

## 📝 Syntaxe

- Block type: Polar2Cart

## 📥 Argument d'entrée

- r - Rayon.
- theta - Angle en radians.

## 📤 Argument de sortie

- x - x = r cos(theta).
- y - y = r sin(theta).

## 📄 Description


Convertit des coordonnées polaires en coordonnées cartésiennes. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Polar2Cart</code> | 
| Libellé | Polar to Cartesian | 

  

<b>Description</b> 

Conversion élément par élément ; une entrée scalaire est étendue à la largeur de l’autre. Ni paramètre ni état. 

<b>Paramètres</b> 

Ce bloc n’a pas de paramètre. 

<b>Algorithmes</b> 

- x = r cos(theta), y = r sin(theta), élément par élément. 

<b>Équation ou règle</b> 
$$x = r\cos\theta, \quad y = r\sin\theta$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Polar2Cart.cpp`



## 🔗 Voir aussi

[Cart2Polar](../../nflow_blocks/math/Cart2Polar.md), [Trigonometry](../../nflow_blocks/math/Trigonometry.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
