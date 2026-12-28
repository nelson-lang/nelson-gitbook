# SaturationDynamic


<p align="center">
<img src="SaturationDynamic.svg" width="72"/>
</p>
Borne un signal entre des limites données par deux signaux d’entrée.

## 📝 Syntaxe

- Block type: SaturationDynamic

## 📥 Argument d'entrée

- up - Limite haute (signal), étendue si scalaire.
- u - Signal numérique u (scalaire ou vecteur).
- lo - Limite basse (signal), étendue si scalaire.

## 📤 Argument de sortie

- y - Signal borné, de la forme de l’entrée la plus large.

## 📄 Description


Borne un signal entre des limites données par deux signaux d’entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>SaturationDynamic</code> | 
| Libellé | Saturation Dynamic | 

  

<b>Description</b> 

La sortie est l’entrée u bornée par les signaux up et lo. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait. 

Le bloc n’a ni paramètre ni état ; sa sortie dépend directement de ses trois entrées. 

<b>Paramètres</b> 

Ce bloc n’a pas de paramètre. 

<b>Algorithmes</b> 

- y = up si u > up, y = lo si u < lo, y = u sinon (up est testé en premier si lo > up), élément par élément. 

<b>Équation ou règle</b> 
$$y = \begin{cases} up & u > up \\ lo & u < lo \\ u & \text{otherwise} \end{cases}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/SaturationDynamic.cpp`



## 🔗 Voir aussi

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [DeadZoneDynamic](../../nflow_blocks/nonlinear/DeadZoneDynamic.md), [RateLimiterDynamic](../../nflow_blocks/nonlinear/RateLimiterDynamic.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
