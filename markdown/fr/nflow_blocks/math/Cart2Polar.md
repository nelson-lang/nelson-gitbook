# Cart2Polar


<p align="center">
<img src="Cart2Polar.svg" width="72"/>
</p>
Convertit des coordonnées cartésiennes en coordonnées polaires.

## 📝 Syntaxe

- Block type: Cart2Polar

## 📥 Argument d'entrée

- x - Coordonnée x.
- y - Coordonnée y.

## 📤 Argument de sortie

- r - Rayon sqrt(x^2 + y^2).
- theta - Angle atan2(y, x) en radians, dans [-pi, pi].

## 📄 Description


Convertit des coordonnées cartésiennes en coordonnées polaires. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Cart2Polar</code> | 
| Libellé | Cartesian to Polar | 

  

<b>Description</b> 

Conversion élément par élément ; une entrée scalaire est étendue à la largeur de l’autre. Ni paramètre ni état. 

<b>Paramètres</b> 

Ce bloc n’a pas de paramètre. 

<b>Algorithmes</b> 

- r = sqrt(x^2 + y^2), theta = atan2(y, x), élément par élément. 

<b>Équation ou règle</b> 
$$r = \sqrt{x^2 + y^2}, \quad \theta = \operatorname{atan2}(y, x)$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Cart2Polar.cpp`



## 🔗 Voir aussi

[Polar2Cart](../../nflow_blocks/math/Polar2Cart.md), [Trigonometry](../../nflow_blocks/math/Trigonometry.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
