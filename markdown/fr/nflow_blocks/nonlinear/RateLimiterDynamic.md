# RateLimiterDynamic


<p align="center">
<img src="RateLimiterDynamic.svg" width="72"/>
</p>
Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée.

## 📝 Syntaxe

- Block type: RateLimiterDynamic

## 📥 Argument d'entrée

- up - Vitesse de montée maximale en unités par seconde (signal), étendue si scalaire.
- u - Signal numérique u (scalaire ou vecteur).
- lo - Vitesse de descente maximale en unités par seconde (signal, en général négatif), étendue si scalaire.

## 📤 Argument de sortie

- y - Signal à vitesse limitée.

## 📄 Description


Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>RateLimiterDynamic</code> | 
| Libellé | Rate Limiter Dynamic | 

  

<b>Description</b> 

Le bloc borne la variation de sa sortie sur un pas de la simulation : elle monte d’au plus up\*dt et descend d’au plus -lo\*dt, dt étant le pas de base. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait. 

La première sortie est la première entrée : y(0) = u(0) (pas de rampe depuis 0 au départ). 

Le bloc travaille en temps discret sur le pas de base : une simulation à pas variable utilise le pas effectué. 

<b>Paramètres</b> 

Ce bloc n’a pas de paramètre. 

<b>Algorithmes</b> 

- y(k) = u(k) bornée dans [y(k-1) + lo\*dt, y(k-1) + up\*dt] ; la borne haute l’emporte si les deux bornes se croisent. 
- La sortie précédente est enregistrée une fois par pas majeur (UPDATE). 

<b>Équation ou règle</b> 
$$y(k) = \min\left(\max\left(u(k),\ y(k-1) + lo\,\Delta t\right),\ y(k-1) + up\,\Delta t\right), \quad y(0) = u(0)$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/RateLimiterDynamic.cpp`



## 🔗 Voir aussi

[RateLimiter](../../nflow_blocks/nonlinear/RateLimiter.md), [SaturationDynamic](../../nflow_blocks/nonlinear/SaturationDynamic.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
