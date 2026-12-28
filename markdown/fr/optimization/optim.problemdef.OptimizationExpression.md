# optim.problemdef.OptimizationExpression

Expression d'optimisation.

## 📝 Syntaxe

- expr = optimexpr(...)
- expr = fcn2optimexpr(f, ...)

## 📥 Argument d'entrée

- value - valeur numérique, variable d'optimisation ou expression utilisée pour créer une expression.
- dimensions - dimensions utilisées pour créer un tableau d'expressions nulles.

## 📤 Argument de sortie

- expr - objet expression d'optimisation.

## 📄 Description


optim.problemdef.OptimizationExpression représente des expressions arithmétiques construites à partir de variables d'optimisation. 

Les expressions peuvent servir d'objectifs ou de parties de contraintes dans un modèle problem-based. 

<b>expr(i) = []</b> supprime des éléments d'une expression. Le membre de droite doit être écrit <b>[]</b> : une variable vide provoque une erreur.

## Fonction(s) utilisée(s)


    optimexpr
    optimvar
  

## 💡 Exemple

Créer une expression scalaire à partir de variables d'optimisation.

```matlab
x = optimvar('x', 2, 1);
expr = (x(1) - 1)^2 + (x(2) - 2)^2
```


## 🔗 Voir aussi

[optimexpr](../optimization/optimexpr.md), [fcn2optimexpr](../optimization/fcn2optimexpr.md), [optimvar](../optimization/optimvar.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
