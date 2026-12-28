# DiscreteTransferFcn


<p align="center">
<img src="DiscreteTransferFcn.svg" width="192"/>
</p>
Implémente une fonction de transfert discrète.

## 📝 Syntaxe

- Block type: DiscreteTransferFcn

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Implémente une fonction de transfert discrète. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteTransferFcn</code> | 
| Libellé | Discrète TF | 

  

<b>Description</b> 

Implémente une fonction de transfert discrète. 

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
| <code>Numerator</code> | [1] | 
| <code>Denominator</code> | [1 -0.5] | 
| <code>SampleTime</code> | 0.1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Numerator</code> 
- <code>Denominator</code> 
- <code>SampleTime</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DiscreteTransferFcn | 
| Famille | Blocs discrets | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT normalise numérateur et dénominateur par le premier coefficient de Denominator et efface les historiques. 
- OUTPUT émet la sortie mémorisée. UPDATE échantillonne a SampleTime, décale les historiques et évalue la récurrence. 
- Un numérateur vide vaut [0], un dénominateur vide vaut [1]. SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. 

<b>Équation ou règle</b> 

discrete transfer-function recurrence 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 Voir aussi

[DiscreteStateSpace](../../nflow_blocks/discrete/DiscreteStateSpace.md), [TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
