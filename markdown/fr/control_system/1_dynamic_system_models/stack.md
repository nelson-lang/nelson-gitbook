# stack

Tableau de modèles.

## 📝 Syntaxe

- sysa = stack(dim, sys1, sys2, ...)

## 📥 Argument d'entrée

- dim - dimension du tableau selon laquelle les modèles sont placés.
- sys1, sys2, ... - modèles ayant le même nombre d'entrées et de sorties et la même période d'échantillonnage.

## 📤 Argument de sortie

- sysa - tableau de modèles.

## 📄 Description


<b>stack</b> place des modèles dans un tableau. <b>sysa(:, :, k)</b> sélectionne le modèle <b>k</b>, et <b>sysa(:, :, k) = sys</b> le remplace. 

Les opérations comme <b>+</b>, <b>\*</b>, <b>feedback</b> ou <b>c2d</b>, et les fonctions comme <b>pole</b> ou <b>dcgain</b>, sont appliquées à chaque modèle. Les résultats sont placés après la deuxième dimension. 

<b>reshape</b> et <b>permute</b> changent les dimensions du tableau. <b>sysa.SamplingGrid</b> contient les valeurs de paramètres de chaque modèle dans une structure. 

Les fonctions de tracé comme <b>bode</b> ouvrent une figure par modèle. Avec des arguments de sortie, elles demandent un seul modèle.

## 💡 Exemple



```matlab
sysa = stack(1, tf(1, [1 1]), tf(1, [1 2]), tf(1, [1 3]));
size(sysa)
dcgain(sysa)
sysa(:, :, 2)
```


## 🔗 Voir aussi

[repsys](../../control_system/1_dynamic_system_models/repsys.md), [nmodels](../../control_system/1_dynamic_system_models/nmodels.md), [tf](../../control_system/1_dynamic_system_models/tf.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [zpk](../../control_system/1_dynamic_system_models/zpk.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
