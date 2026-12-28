# UnitConversion


<p align="center">
<img src="UnitConversion.svg" width="72"/>
</p>
Convertit un signal d'une unité dans une autre.

## 📝 Syntaxe

- Block type: UnitConversion

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Convertit un signal d'une unité dans une autre. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>UnitConversion</code> | 
| Libellé | Unit Conversion | 

  

<b>Description</b> 

Donne l'entrée, exprimée en <b>InputUnit</b>, en <b>OutputUnit</b>. Chaque unité est ramenée à un facteur et un décalage par rapport aux unités de base SI (kg, m, s, A, K, mol, cd) et au radian ; les deux unités doivent avoir les mêmes dimensions. 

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
| <code>InputUnit</code> | m | 
| <code>OutputUnit</code> | mm | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>InputUnit</code> 
- <code>OutputUnit</code> 

<b>Unités</b> 

Une unité est un produit de facteurs séparés par <b>.</b> ou <b>\*</b> ; les facteurs placés après <b>/</b> sont au dénominateur, et un exposant entier suit un facteur (<code>m/s2</code>, <code>kg.m2/s2</code>, <code>s^-1</code>, <code>km/h</code>). Un facteur est un symbole, éventuellement précédé d'un préfixe SI (Y Z E P T G M k h da d c m u n p f a z y). 

Symboles : <code>1</code>, <code>%</code>, <code>g</code>, <code>t</code>, <code>lb</code>, <code>m</code>, <code>in</code>, <code>ft</code>, <code>mi</code>, <code>s</code>, <code>min</code>, <code>h</code>, <code>d</code>, <code>A</code>, <code>K</code>, <code>degC</code>, <code>degF</code>, <code>degR</code>, <code>mol</code>, <code>cd</code>, <code>rad</code>, <code>sr</code>, <code>deg</code>, <code>rev</code>, <code>rpm</code>, <code>Hz</code>, <code>N</code>, <code>lbf</code>, <code>Pa</code>, <code>bar</code>, <code>atm</code>, <code>psi</code>, <code>J</code>, <code>Wh</code>, <code>eV</code>, <code>W</code>, <code>C</code>, <code>V</code>, <code>F</code>, <code>Ohm</code>, <code>S</code>, <code>Wb</code>, <code>T</code>, <code>H</code>, <code>l</code>, <code>L</code>. 

Les décalages de <code>degC</code> et <code>degF</code> s'appliquent à une température absolue écrite seule ; dans une unité composée (<code>degC/s</code>) l'unité est un écart et n'a pas de décalage. Des unités incompatibles ou inconnues arrêtent la simulation à l'initialisation. 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | UnitConversion | 
| Famille | Blocs mathématiques | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT résout les deux unités et arrête la simulation si une unité est inconnue ou si les unités sont incompatibles. 
- Bloc algébrique, élément par élément. Le premier port d'entrée est requis. 
- NFlow.ssp.import insère ce bloc pour les conversions d'unités des connexions SSP ; NFlow.ssp.export le réécrit comme conversion d'unité de la connexion. 

<b>Équation ou règle</b> 
$$y = \frac{f_{in}}{f_{out}} u + \frac{o_{in} - o_{out}}{f_{out}}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/UnitConversion.cpp`



## 🔗 Voir aussi

[Gain](../../nflow_blocks/math/Gain.md), [Bias](../../nflow_blocks/math/Bias.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.1.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
