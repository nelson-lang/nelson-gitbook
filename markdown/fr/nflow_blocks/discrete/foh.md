# foh


<p align="center">
<img src="foh.svg" width="192"/>
</p>
Maintien d ordre un pour valeurs d entrée échantillonnées.

## 📝 Syntaxe

- Block type: foh

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Maintien d ordre un pour valeurs d entrée échantillonnées. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>foh</code> | 
| Libellé | FOH | 

  

<b>Description</b> 

Maintien d ordre un pour valeurs d entrée échantillonnées. 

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
| <code>SampleTime</code> | 0.1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>SampleTime</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | foh | 
| Famille | Blocs discrets | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface les échantillons précédent/courant et planifie l échantillonnage. 
- OUTPUT émet la sortie maintenue interpolée. UPDATE échantillonne l entrée a SampleTime. 
- SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. 

<b>Équation ou règle</b> 

linear interpolation between sampled values 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/foh.cpp`



## 🔗 Voir aussi

[ZeroOrderHold](../../nflow_blocks/discrete/ZeroOrderHold.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
