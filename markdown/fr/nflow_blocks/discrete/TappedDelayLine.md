# TappedDelayLine


<p align="center">
<img src="TappedDelayLine.svg" width="72"/>
</p>
Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur.

## 📝 Syntaxe

- Block type: TappedDelayLine

## 📥 Argument d'entrée

- u - Signal numérique scalaire.

## 📤 Argument de sortie

- y - Vecteur des N échantillons retardés (N + 1 avec includeCurrent).

## 📄 Description


Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>TappedDelayLine</code> | 
| Libellé | Tapped Delay | 

  

<b>Description</b> 

Le bloc échantillonne son entrée scalaire à sa propre période et sort les N échantillons précédents dans un vecteur. Entre deux instants d’échantillonnage, la sortie est maintenue. 

Avec includeCurrent activé, l’échantillon courant est ajouté : en dernier avec Oldest, en premier avec Newest. Le bloc lit alors directement son entrée ; sinon il rompt une boucle algébrique. 

Les ports de sortie du code généré sont out\_<id>, out\_<id>\_p1, ... (un par élément). 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>NumDelays</code> | 4 | Nombre de retards N : un entier positif (le -1 du standard de fait, qui déduit N, n’est pas pris en charge). | 
| <code>vinit</code> | 0 | Valeur des échantillons avant le premier instant (un scalaire fini). | 
| <code>DelayOrder</code> | Oldest | Oldest : l’échantillon le plus ancien en premier ; Newest : le plus récent en premier. | 
| <code>includeCurrent</code> | off | on : ajoute l’entrée courante à la sortie. | 
| <code>samptime</code> | -1 | Période d’échantillonnage en secondes ; -1 prend le pas de base. | 

 

<b>Algorithmes</b> 

- À chaque instant k, l’historique contient u(k-1), ..., u(k-N) ; la sortie en est tirée (avec u(k) si includeCurrent), puis u(k) entre dans l’historique. 
- Une entrée vectorielle, un NumDelays qui n’est pas un entier positif, un DelayOrder inconnu ou une période ni égale à -1 ni positive sont des erreurs. 

<b>Équation ou règle</b> 
$$y = \left[u(k-N), \dots, u(k-1)\right] \ \text{(Oldest)}, \quad y = \left[u(k-1), \dots, u(k-N)\right] \ \text{(Newest)}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/TappedDelayLine.cpp`



## 🔗 Voir aussi

[Delay](../../nflow_blocks/discrete/Delay.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
