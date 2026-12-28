# Ramp


<p align="center">
<img src="Ramp.svg" width="192"/>
</p>
Génère une rampe commençant a start.

## 📝 Syntaxe

- Block type: Ramp

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Génère une rampe commençant a start. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>Ramp</code> | 
| Libellé | Ramp | 

  

<b>Description</b> 

Génère une rampe commençant a start. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>slope</code> | 1 | 
| <code>start</code> | 0 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>slope</code> 
- <code>start</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Ramp | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- Avant start, la sortie vaut 0; à partir de start, elle vaut slope \* (t - start). 

<b>Équation ou règle</b> 
$$y = \begin{cases} slope\,(t - start), & t \ge start \\ 0, & t < start \end{cases}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Ramp.cpp`



## 🔗 Voir aussi

[Step](../../nflow_blocks/source/Step.md), [Sin](../../nflow_blocks/source/Sin.md), [Clock](../../nflow_blocks/source/Clock.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
