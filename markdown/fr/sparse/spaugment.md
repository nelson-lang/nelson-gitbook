# spaugment

Construit une matrice sparse augmentée pour les moindres carrés.

## 📝 Syntaxe

- S = spaugment(A)
- S = spaugment(A, c)

## 📥 Argument d'entrée

- A - matrice 2-D numérique ou logique non vide, sparse ou pleine.
- c - facteur d'échelle du résidu. Le premier élément est utilisé. La valeur par défaut est max(max(abs(A))) / 1000.

## 📤 Argument de sortie

- S - matrice sparse augmentée.

## 📄 Description


<b>spaugment</b> construit la matrice sparse <b>[c \* I, A; A', 0]</b>. 

Cette matrice est utile pour réécrire des problèmes sparse de moindres carrés sous forme de systèmes symétriques indéfinis. 

Les entrées double, single, logiques, double complexes et single complexes sont prises en charge. La sortie est sparse, et les entrées sparse numériques single conservent la classe single. 

Les valeurs nulles stockées dans <b>A</b> sparse sont ignorées par les opérations sparse utilisées pour former la matrice augmentée.

## 💡 Exemples



```matlab
A = sparse([1 0; 2 3; 0 4]);
S = spaugment(A, 2)

```


```matlab
A = sparse(single([1 + 2i 0; 0 3]));
S = spaugment(A, single(2))

```


## 🔗 Voir aussi

[sparse](../sparse/sparse.md), [speye](../sparse/speye.md), [lsqr](../linear_algebra/6_iterative_solvers/lsqr.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
