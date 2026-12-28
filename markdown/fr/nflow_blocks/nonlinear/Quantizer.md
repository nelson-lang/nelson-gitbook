# Quantizer


<p align="center">
<img src="Quantizer.svg" width="72"/>
</p>
Arrondit l entrée au plus proche intervalle.

## 📝 Syntaxe

- Block type: Quantizer

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Arrondit l entrée au plus proche intervalle. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>Quantizer</code> | 
| Libellé | Quantizer | 

  

<b>Description</b> 

Arrondit l entrée au plus proche intervalle. 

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
| <code>QuantizationInterval</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>QuantizationInterval</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Quantizer | 
| Famille | Blocs non linéaires | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. L entrée 1 est requise. 
- QuantizationInterval est converti en abs(QuantizationInterval); les valeurs sous 1e-12 sont remplacées par 1. 

<b>Équation ou règle</b> 
$$y = QuantizationInterval\,\operatorname{round}\left(\frac{u}{QuantizationInterval}\right)$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Quantizer.cpp`



## 🔗 Voir aussi

[RateLimiter](../../nflow_blocks/nonlinear/RateLimiter.md), [Saturate](../../nflow_blocks/nonlinear/Saturate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
