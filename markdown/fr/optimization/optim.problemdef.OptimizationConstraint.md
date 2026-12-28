# optim.problemdef.OptimizationConstraint

Contraintes d'optimisation.

## 📝 Syntaxe

- constr = optimconstr(...)
- prob.Constraints.name = constr

## 📥 Argument d'entrée

- left, relation, right - expression gauche, opérateur de relation et expression droite utilisés pour construire une contrainte.
- prob.Constraints.name - emplacement de contrainte nommée dans un problème d'optimisation.

## 📤 Argument de sortie

- constr - objet contrainte d'optimisation.

## 📄 Description


optim.problemdef.OptimizationConstraint représente des contraintes construites à partir de variables et d'expressions d'optimisation. 

Les contraintes sont attachées à un OptimizationProblem via sa propriété Constraints. 

<b>constr(i) = []</b> supprime des éléments d'une contrainte. Le membre de droite doit être écrit <b>[]</b> : une variable vide provoque une erreur.

## Fonction(s) utilisée(s)


    optimvar
    optimproblem
  

## 💡 Exemple

Construire une contrainte à partir de variables d'optimisation.

```matlab
x = optimvar('x', 2, 1, 'LowerBound', 0);
constr = x(1) + x(2) <= 4
```


## 🔗 Voir aussi

[optimconstr](../optimization/optimconstr.md), [optimproblem](../optimization/optimproblem.md), [solve](../optimization/solve.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
