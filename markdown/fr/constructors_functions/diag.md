# diag

Obtenir les éléments diagonaux d'une matrice ou créer une matrice diagonale.

## 📝 Syntaxe

- D = diag(V)
- X = diag(A)
- D = diag(V, k)
- X = diag(A, k)

## 📥 Argument d'entrée

- V - Éléments diagonaux
- A - Matrice d'entrée

## 📤 Argument de sortie

- D - vecteur
- X - matrice

## 📄 Description


<b>diag</b> retourne les éléments diagonaux d'une matrice ou crée une matrice diagonale. 

Les entrées pleines et creuses de type double, single (réelles ou complexes) et logical sont prises en charge ; une entrée creuse donne un résultat creux. 

Une diagonale extraite d'une matrice complexe est réelle si aucune de ses valeurs n'a de partie imaginaire.

## 💡 Exemple



```matlab
diag(eye(3))
diag(diag(eye(3)))
```


## 🔗 Voir aussi

[ones](../constructors_functions/ones.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | prise en charge des entrées creuses single ; une diagonale extraite d'une matrice complexe est réelle si ses valeurs sont réelles |

<!--
## 👤 Auteur

Allan CORNET
-->
