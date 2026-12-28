# Bias


<p align="center">
<img src="Bias.svg" width="72"/>
</p>
Ajoute un biais constant a l entrée.

## 📝 Syntaxe

- Block type: Bias

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Ajoute un biais constant a l entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Bias</code> | 
| Libellé | Bias | 

  

<b>Description</b> 

Ajoute un biais constant a l entrée. 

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
| <code>Bias</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Bias</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Bias | 
| Famille | Blocs mathématiques | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. Le premier port d entrée est requis. 
- Le paramètre Bias est résolu par le resolueur numérique NFlow. 

<b>Équation ou règle</b> 
$$y = u + Bias$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Bias.cpp`



## 🔗 Voir aussi

[Gain](../../nflow_blocks/math/Gain.md), [Sum](../../nflow_blocks/math/Sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
