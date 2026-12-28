# pagelsqminnorm

Solution des moindres carrés de norme minimale page par page.

## 📝 Syntaxe

- X = pagelsqminnorm(A, B)
- X = pagelsqminnorm(A, B, tol)
- X = pagelsqminnorm(..., rankWarn)

## 📥 Argument d'entrée

- A - un tableau N-D single ou double.
- B - un tableau N-D single ou double avec autant de lignes que <b>A</b>.
- tol - tolérance de rang, voir <b>lsqminnorm</b>.
- rankWarn - <b>'nowarn'</b> (par défaut) ou <b>'warn'</b>.

## 📤 Argument de sortie

- X - le tableau des solutions : <b>X(:,:,i) = lsqminnorm(A(:,:,i), B(:,:,i))</b>.

## 📄 Description


<b>X = pagelsqminnorm(A, B)</b> applique <b>lsqminnorm</b> à chaque page. Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée.

## 💡 Exemple



```matlab
X = pagelsqminnorm(cat(3, [1 2; 2 4], [1 0; 0 2]), cat(3, [1; 2], [1; 1]))
```


## 🔗 Voir aussi

[lsqminnorm](../../linear_algebra/1_linear_systems/lsqminnorm.md), [pagemldivide](../../linear_algebra/4_matrix_functions/pagemldivide.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
