# pagepinv

Pseudo-inverse page par page.

## 📝 Syntaxe

- Y = pagepinv(X)
- Y = pagepinv(X, tol)

## 📥 Argument d'entrée

- X - un tableau N-D single ou double.
- tol - tolérance sur les valeurs singulières utilisée pour chaque page.

## 📤 Argument de sortie

- Y - le tableau des pseudo-inversés : <b>Y(:,:,i) = pinv(X(:,:,i))</b>.

## 📄 Description


<b>Y = pagepinv(X)</b> renvoie la pseudo-inverse de Moore-Penrose de chaque page de <b>X</b>. Une page m x n donne une page n x m. 

<b>Y = pagepinv(X, tol)</b> considère comme nulles les valeurs singulières inférieures à <b>tol</b>. Par défaut, chaque page utilise la tolérance de <b>pinv</b>.

## 💡 Exemple



```matlab
Y = pagepinv(cat(3, [1 2; 2 4], [1 0; 0 2]))
```


## 🔗 Voir aussi

[pinv](../../elementary_functions/2_elementary_math/pinv.md), [pageinv](../../linear_algebra/4_matrix_functions/pageinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
