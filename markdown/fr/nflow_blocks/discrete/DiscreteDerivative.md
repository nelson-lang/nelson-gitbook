# DiscreteDerivative


<p align="center">
<img src="DiscreteDerivative.svg" width="192"/>
</p>
Dérivée en temps discret : y(k) = K u(k)/Ts - K u(k-1)/Ts.

## 📝 Syntaxe

- Type de bloc: DiscreteDerivative

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie, de la largeur de l'entrée.

## 📄 Description


Dérivée en temps discret : y(k) = K u(k)/Ts - K u(k-1)/Ts. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteDerivative</code> | 
| Libellé | Discrete Derivative | 

  

<b>Description</b> 

Le bloc suit l'équation du bloc du standard de fait : à chaque instant d'échantillonnage, y(k) = K u(k)/Ts - x(k) et x(k+1) = K u(k)/Ts, où x est l'entrée pondérée précédente K u/Ts et ICPrevScaledInput sa valeur initiale. Après le premier échantillon, y(k) = K (u(k) - u(k-1)) / Ts. 

La sortie lit l'entrée courante (transmission directe) et est maintenue entre deux instants d'échantillonnage. Auto-cadencé : le bloc garde sa période dans un sous-système. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>gainval</code> | 1 | Gain K. | 
| <code>ICPrevScaledInput</code> | 0 | Valeur initiale de l'entrée pondérée précédente K u/Ts : un scalaire, ou une valeur par élément. | 
| <code>SampleTime</code> | -1 | Période d'échantillonnage Ts en secondes : -1 hérite du pas du modèle ; elle doit être finie. | 

 

<b>Algorithmes</b> 

- INIT charge ICPrevScaledInput ; une longueur autre que 1 ou la largeur du signal, ou une SampleTime infinie, est une erreur. 
- ALGEBRAIC calcule y à un instant d'échantillonnage et la maintient entre deux ; UPDATE range K u/Ts à l'instant d'échantillonnage. 

<b>Équation ou règle</b> 
$$y(k) = \frac{K\,u(k)}{T_s} - x(k), \quad x(k+1) = \frac{K\,u(k)}{T_s}, \quad x(0) = ICPrevScaledInput$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteDerivative.cpp`



## 🔗 Voir aussi

[Derivative](../../nflow_blocks/continuous/Derivative.md), [Difference](../../nflow_blocks/discrete/Difference.md), [DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
