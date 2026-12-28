# ordschur

Réordonne les valeurs propres d'une décomposition de Schur.

## 📝 Syntaxe

- [US, TS] = ordschur(U, T, select)
- [US, TS] = ordschur(U, T, region)
- [US, TS] = ordschur(U, T, clusters)

## 📥 Argument d'entrée

- U, T - matrices renvoyées par schur.
- select - vecteur logique : les valeurs propres choisies viennent en premier.
- region - 'lhp', 'rhp' (demi-plan gauche ou droit), 'udi' ou 'udo' (intérieur ou extérieur du disque unité).
- clusters - vecteur d'indices de groupes : les groupes sont triés par ordre décroissant.

## 📤 Argument de sortie

- US, TS - décomposition réordonnée : US\*TS\*US' = U\*T\*U'.

## 📄 Description


<b>ordschur</b> réordonne une décomposition de Schur pour placer les valeurs propres choisies en haut à gauche de TS.

## 💡 Exemple



```matlab
A = [1 2; 3 -4];
[U, T] = schur(A);
[US, TS] = ordschur(U, T, 'rhp');
ordeig(TS)
norm(US * TS * US' - A)
```


## 🔗 Voir aussi

[schur](../../linear_algebra/3_eigen_singular_values/schur.md), [ordeig](../../linear_algebra/3_eigen_singular_values/ordeig.md), [ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
