# pagesvd

Décomposition en valeurs singulières page par page.

## 📝 Syntaxe

- S = pagesvd(X)
- [U, S, V] = pagesvd(X)
- [U, S, V] = pagesvd(X, 'econ')
- [...] = pagesvd(..., outputForm)

## 📥 Argument d'entrée

- X - un tableau N-D single ou double.
- 'econ' - décomposition économique (<b>0</b> est aussi accepté).
- outputForm - <b>'vector'</b> ou <b>'matrix'</b> : forme des valeurs singulières.

## 📤 Argument de sortie

- S - valeurs singulières de chaque page, en colonne (forme vecteur) ou en matrice diagonale.
- U - vecteurs singuliers à gauche de chaque page.
- V - vecteurs singuliers à droite de chaque page.

## 📄 Description


<b>S = pagesvd(X)</b> renvoie les valeurs singulières de chaque page <b>X(:,:,i)</b> par ordre décroissant, une colonne par page. 

<b>[U, S, V] = pagesvd(X)</b> renvoie la décomposition complète <b>X(:,:,i) = U(:,:,i) \* S(:,:,i) \* V(:,:,i)'</b>, avec <b>S</b> sous forme de matrice par défaut. 

Avec <b>'econ'</b>, seuls les <b>min(m, n)</b> premiers vecteurs singuliers sont gardés. <b>outputForm</b> choisit la forme vecteur ou matrice de <b>S</b> quel que soit le nombre de sorties.

## 💡 Exemple



```matlab
X = cat(3, [4 1; 2 3], [2 0; 1 5]);
S = pagesvd(X)
[U, S, V] = pagesvd(X, 'econ');
```


## 🔗 Voir aussi

[svd](../../linear_algebra/3_eigen_singular_values/svd.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
