# DiscreteFir


<p align="center">
<img src="DiscreteFir.svg" width="192"/>
</p>
Filtre à réponse impulsionnelle finie : y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

## 📝 Syntaxe

- Type de bloc: DiscreteFir

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie, de la largeur de l'entrée.

## 📄 Description


Filtre à réponse impulsionnelle finie : y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteFir</code> | 
| Libellé | Discrete FIR Filter | 

  

<b>Description</b> 

Coefficients est la réponse impulsionnelle h0, h1, ..., hn, en puissances croissantes de z^-1 (forme directe). Le bloc est le DiscreteFilter de numérateur Coefficients et de dénominateur 1. 

Le bloc exécute le noyau de DiscreteTransferFcn : ses paramètres deviennent une fonction de transfert en z (normalisée par le premier coefficient du dénominateur), évaluée par la récurrence en forme directe I à chaque instant d'échantillonnage et maintenue entre deux instants. La sortie lit l'entrée courante (transmission directe quand le premier coefficient du numérateur est non nul). Auto-cadencé : le bloc garde sa période dans un sous-système. 

InitialStates sont les entrées précédentes u(-1), u(-2), ..., u(-n) : un scalaire les fixe toutes. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Coefficients</code> | [0.5, 0.5] | Coefficients du filtre h0, h1, ... en puissances croissantes de z^-1. | 
| <code>InitialStates</code> | 0 | Les entrées précédentes u(-1), ..., u(-n) : un scalaire ou n valeurs. | 
| <code>SampleTime</code> | -1 | Période d'échantillonnage en secondes : -1 hérite du pas du modèle, inf est une période constante (un seul échantillon), un texte est évalué sur les variables du modèle. | 

 

<b>Algorithmes</b> 

- INIT charge les entrées précédentes ; des Coefficients vides ou un InitialStates d'une autre longueur que 1 ou n est une erreur. 
- ALGEBRAIC calcule la somme à un instant d'échantillonnage et la maintient entre deux ; UPDATE décale l'historique des entrées. 

<b>Équation ou règle</b> 
$$y(k) = \sum_{i=0}^{n} h_i \, u(k-i)$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 Voir aussi

[DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [Delay](../../nflow_blocks/discrete/Delay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
