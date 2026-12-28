# qz

Décomposition de Schur généralisée.

## 📝 Syntaxe

- AA = qz(A, B)
- [AA, BB, Q, Z] = qz(A, B)
- [AA, BB, Q, Z, V, W] = qz(A, B)
- [...] = qz(A, B, 'real')
- [...] = qz(A, B, 'complex')

## 📥 Argument d'entrée

- A, B - matrices carrées pleines de même taille, double ou single.
- 'real' ou 'complex' - forme du résultat.

## 📤 Argument de sortie

- AA, BB - matrices triangulaires supérieures ; AA a des blocs 2x2 pour les valeurs propres complexes dans la forme réelle.
- Q, Z - matrices unitaires telles que Q\*A\*Z = AA et Q\*B\*Z = BB.
- V, W - vecteurs propres généralisés à droite et à gauche.

## 📄 Description


<b>qz</b> calcule la décomposition de Schur généralisée de deux matrices. 

Sans option, le résultat est complexe, sauf si A et B sont réelles et que toutes les valeurs propres sont réelles. 

<b>ordeig</b> donne les valeurs propres et <b>ordqz</b> change leur ordre.

## 💡 Exemple



```matlab
A = [1 2; 3 4];
B = [2 0; 1 3];
[AA, BB, Q, Z] = qz(A, B)
norm(Q * A * Z - AA)
```


## 🔗 Voir aussi

[ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md), [ordeig](../../linear_algebra/3_eigen_singular_values/ordeig.md), [schur](../../linear_algebra/3_eigen_singular_values/schur.md), [eig](../../linear_algebra/3_eigen_singular_values/eig.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
