# DeadZoneDynamic


<p align="center">
<img src="DeadZoneDynamic.svg" width="72"/>
</p>
Sortie nulle dans une zone donnée par deux signaux d’entrée.

## 📝 Syntaxe

- Block type: DeadZoneDynamic

## 📥 Argument d'entrée

- up - Limite haute (signal), étendue si scalaire.
- u - Signal numérique u (scalaire ou vecteur).
- lo - Limite basse (signal), étendue si scalaire.

## 📤 Argument de sortie

- y - Sortie, de la forme de l’entrée la plus large.

## 📄 Description


Sortie nulle dans une zone donnée par deux signaux d’entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>DeadZoneDynamic</code> | 
| Libellé | Dead Zone Dynamic | 

  

<b>Description</b> 

La sortie est nulle tant que u reste dans [lo, up] ; en dehors, elle vaut l’écart entre u et la borne la plus proche. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait. 

Le bloc n’a ni paramètre ni état ; sa sortie dépend directement de ses trois entrées. 

<b>Paramètres</b> 

Ce bloc n’a pas de paramètre. 

<b>Algorithmes</b> 

- y = u - up si u > up, y = u - lo si u < lo, y = 0 sinon, élément par élément. 

<b>Équation ou règle</b> 
$$y = \begin{cases} u - up & u > up \\ u - lo & u < lo \\ 0 & \text{otherwise} \end{cases}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/DeadZoneDynamic.cpp`



## 🔗 Voir aussi

[DeadZone](../../nflow_blocks/nonlinear/DeadZone.md), [SaturationDynamic](../../nflow_blocks/nonlinear/SaturationDynamic.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
