# Delay


<p align="center">
<img src="Delay.svg" width="72"/>
</p>
Retarde un signal échantillonné d’un nombre entier d’échantillons.

## 📝 Syntaxe

- Type de bloc: Delay

## 📥 Argument d'entrée

- u - Signal numérique u (scalaire ou vecteur).
- d - Longueur du retard, lorsque DelayLengthSource vaut Input port (arrondie, au moins 1, bornée par DelayLengthUpperLimit).
- enable - Ligne d’activation, lorsque ShowEnablePort est activé : le bloc s’exécute tant qu’elle est positive.
- reset - Ligne de réinitialisation externe, lorsque ExternalReset ne vaut pas None.
- x0 - Condition initiale, lorsque InitialConditionSource vaut Input port (lue au premier instant d’échantillonnage).

## 📤 Argument de sortie

- y - L’entrée retardée de la longueur du retard.

## 📄 Description


Retarde un signal échantillonné d’un nombre entier d’échantillons. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>Delay</code> | 
| Libellé | Discrete Delay | 

  

<b>Description</b> 

Le bloc produit son entrée retardée de DelayLength échantillons de période SampleTime. Pendant les DelayLength premiers échantillons, la sortie vaut InitialCondition. 

Les ports d’entrée suivent l’ordre u, d, enable, reset, x0 ; seuls les ports demandés par les paramètres sont affichés. 

Sans autre port que u, le bloc répond depuis sa mémoire et rompt une boucle algébrique. Un port de longueur, d’activation, de réinitialisation ou de condition initiale fait lire au bloc ses entrées courantes (traversée directe sur ces ports). 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>DelayLength</code> | 1 | Longueur du retard en échantillons (au moins 1). | 
| <code>DelayLengthSource</code> | Dialog | Dialog : DelayLength ; Input port : l’entrée d. | 
| <code>DelayLengthUpperLimit</code> | 100 | Plus grand retard lu sur l’entrée d (la taille de la mémoire). | 
| <code>InitialCondition</code> | 0 | Sortie des premiers échantillons et valeur restaurée par une réinitialisation : un scalaire, ou une valeur par élément. | 
| <code>InitialConditionSource</code> | Dialog | Dialog : InitialCondition ; Input port : l’entrée x0. | 
| <code>ExternalReset</code> | None | None, Rising, Falling, Either (fronts de la ligne reset), Level (tant qu’elle est non nulle et à son retour à zéro) ou Level hold (tant qu’elle est non nulle). | 
| <code>ShowEnablePort</code> | off | on : ajoute l’entrée enable ; tant qu’elle n’est pas positive, le bloc maintient sa sortie et sa mémoire. | 
| <code>SampleTime</code> | 0.1 | Période d’échantillonnage en secondes ; -1 et 0 prennent le pas de base, inf échantillonne une seule fois. | 

 

<b>Algorithmes</b> 

- INIT remplit la mémoire avec InitialCondition ; un InitialCondition dont la longueur n’est ni 1 ni la largeur du signal est une erreur, de même qu’une valeur de paramètre inconnue. 
- À chaque instant d’échantillonnage : une réinitialisation remplit la mémoire avec la condition initiale et la produit en sortie ; sinon la sortie est la valeur mémorisée il y a d échantillons ; puis l’entrée entre dans la mémoire. 
- Une longueur lue sur l’entrée d est arrondie à l’entier le plus proche et bornée par DelayLengthUpperLimit ; une longueur inférieure à 1 arrête la simulation avec une erreur. 

<b>Équation ou règle</b> 
$$y_k = u_{k-D}, \quad y_k = InitialCondition \text{ for } k < D$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/Delay.cpp`



## 🔗 Voir aussi

[UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [Memory](../../nflow_blocks/discrete/Memory.md), [TransportDelay](../../nflow_blocks/continuous/TransportDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | paramètres InitialCondition, DelayLengthSource, InitialConditionSource, ExternalReset et ShowEnablePort |

<!--
## 👤 Auteur

Allan CORNET
-->
