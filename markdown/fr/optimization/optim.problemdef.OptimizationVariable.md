# optim.problemdef.OptimizationVariable

Variable pour expressions d'optimisation.

## 📝 Syntaxe

- x = optimvar(name)
- x = optimvar(name, n, m, Name, Value)

## 📥 Argument d'entrée

- name - nom de variable utilisé dans les expressions générées et les structures de solution.
- n, m - dimensions optionnelles pour les variables vectorielles ou matricielles.
- Name, Value - propriétés de variable comme LowerBound, UpperBound et Type.

## 📤 Argument de sortie

- x - objet variable d'optimisation.

## 📄 Description


optim.problemdef.OptimizationVariable représente des variables scalaires ou tableaux utilisées pour construire des expressions d'optimisation. 

Créez des variables avec optimvar, puis combinez-les dans des objectifs et des contraintes.

## Fonction(s) utilisée(s)


    optimvar
  

## 💡 Exemple

Créer une variable a deux éléments et l'utiliser dans une expression.

```matlab
x = optimvar('x', 2, 1, 'LowerBound', 0);
expr = (x(1) - 1)^2 + (x(2) - 2)^2
```


## 🔗 Voir aussi

[optimvar](../optimization/optimvar.md), [optimexpr](../optimization/optimexpr.md), [optimproblem](../optimization/optimproblem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
