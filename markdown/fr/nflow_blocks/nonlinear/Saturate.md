# Saturate


<p align="center">
<img src="Saturate.svg" width="192"/>
</p>
Borne l entrée entre LowerLimit et UpperLimit.

## 📝 Syntaxe

- Block type: Saturate

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Borne l entrée entre LowerLimit et UpperLimit. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>Saturate</code> | 
| Libellé | Saturation | 

  

<b>Description</b> 

Borne l entrée entre LowerLimit et UpperLimit. 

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
| <code>LowerLimit</code> | -1 | 
| <code>UpperLimit</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LowerLimit</code> 
- <code>UpperLimit</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Saturate | 
| Famille | Blocs non linéaires | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. L entrée 1 est requise. 
- LowerLimit et UpperLimit sont résolus numériquement; les valeurs natives par défaut sont moins et plus l infini. 

<b>Équation ou règle</b> 
$$y = \operatorname{clamp}(u,\,LowerLimit,\,UpperLimit)$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Saturate.cpp`



## 🔗 Voir aussi

[DeadZone](../../nflow_blocks/nonlinear/DeadZone.md), [RateLimiter](../../nflow_blocks/nonlinear/RateLimiter.md), [MinMax](../../nflow_blocks/math/MinMax.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
