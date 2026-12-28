# isstable

Détermine si un filtre numérique ou un modèle est stable.

## 📝 Syntaxe

- tf = isstable(B, A)
- tf = isstable(SOS)
- tf = isstable(sys)
- tf = isstable(sys, 'elem')

## 📥 Argument d'entrée

- B, A - coefficients du numérateur et du dénominateur d'un filtre numérique : vecteurs numériques.
- SOS - sections du second ordre d'un filtre numérique : matrice à six colonnes.
- sys - modèle tf, ss ou zpk, ou tableau de modèles.
- 'elem' - renvoie une valeur pour chaque modèle d'un tableau.

## 📤 Argument de sortie

- tf - valeur logique : true quand le filtre ou le modèle est stable. Avec 'elem', tableau logique de la taille du tableau de modèles.

## 📄 Description


<b>tf = isstable(B, A)</b> et <b>tf = isstable(SOS)</b> renvoient true quand tous les pôles du filtre numérique sont strictement à l'intérieur du cercle unité. Un filtre sans pôle est stable. 

<b>tf = isstable(sys)</b> renvoie true quand tous les pôles d'un modèle à temps continu ont une partie réelle négative, ou quand tous les pôles d'un modèle à temps discret ont un module inférieur à 1. 

Pour un tableau de modèles, <b>isstable(sys)</b> est vrai quand tous les modèles sont stables, et <b>isstable(sys, 'elem')</b> teste chaque modèle. 

Un modèle avec des retards internes provoque une erreur.

## 💡 Exemples

Filtres numériques

```matlab
% pôle en 0.5
isstable(1, [1, -0.5])
% pôle en 1.5
isstable(1, [1, -1.5])

```
Sections du second ordre

```matlab
isstable([1, 2, 1, 1, -0.5, 0.2; 1, 0, 0, 1, 0.3, 0])

```
Tableau de modèles

```matlab
sys = stack(1, zpk([], -2, 1), zpk([], 2, 1));
isstable(sys)
isstable(sys, 'elem')

```


## 🔗 Voir aussi

[pole](../../control_system/1_dynamic_system_models/pole.md), [tf](../../control_system/1_dynamic_system_models/tf.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [zpk](../../control_system/1_dynamic_system_models/zpk.md), [tf2zp](../../signal_processing/4_digital_filters/tf2zp.md), [isfir](../../signal_processing/4_digital_filters/isfir.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
