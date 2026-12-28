# Memory


<p align="center">
<img src="Memory.svg" width="192"/>
</p>
Produit son entrée du pas majeur précédent.

## 📝 Syntaxe

- Type de bloc: Memory

## 📥 Argument d'entrée

- u - Signal numérique u (scalaire ou vecteur).

## 📤 Argument de sortie

- y - L’entrée du pas majeur précédent.

## 📄 Description


Produit son entrée du pas majeur précédent. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>Memory</code> | 
| Libellé | Memory | 

  

<b>Description</b> 

Le bloc retient son entrée pendant un pas majeur : sa sortie est l’entrée du pas majeur précédent, et InitialCondition au premier pas. Il n’a pas de traversée directe : il rompt donc une boucle algébrique. 

Avec InheritSampleTime activé, le bloc prend la période d’échantillonnage du bloc qui pilote son entrée lorsque celui-ci déclare un SampleTime positif ; il retarde alors d’un échantillon à cette cadence. Seul le pilote direct est examiné : un pilote qui hérite lui-même de sa cadence, ou situé à un autre niveau de sous-système, laisse le bloc s’exécuter à chaque pas majeur. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>InitialCondition</code> | 0 | Sortie au premier pas : un scalaire, ou une valeur par élément du signal. | 
| <code>InheritSampleTime</code> | off | off : le bloc s’exécute à chaque pas majeur ; on : il prend la période positive de son pilote. | 

 

<b>Algorithmes</b> 

- INIT charge InitialCondition ; un InitialCondition dont la longueur n’est ni 1 ni la largeur du signal est une erreur. 
- OUTPUT écrit la valeur mémorisée ; UPDATE mémorise l’entrée courante (à chaque instant d’échantillonnage de la cadence héritée, s’il y en a une). 

<b>Équation ou règle</b> 
$$y_n = u_{n-1}, \quad y_0 = InitialCondition$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/Memory.cpp`



## 🔗 Voir aussi

[UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [Delay](../../nflow_blocks/discrete/Delay.md), [ZeroOrderHold](../../nflow_blocks/discrete/ZeroOrderHold.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
