# accumarray

Construit un tableau par accumulation.

## 📝 Syntaxe

- A = accumarray(subs, val)
- A = accumarray(subs, val, sz)
- A = accumarray(subs, val, sz, fun)
- A = accumarray(subs, val, sz, fun, fillval)
- A = accumarray(subs, val, sz, fun, fillval, issparse)

## 📥 Argument d'entrée

- subs - indices : vecteur colonne, matrice d'entiers positifs (une colonne par dimension) ou tableau de cellules de vecteurs d'indices.
- val - valeurs à accumuler : vecteur ou scalaire, numérique, logique ou caractère.
- sz - taille de la sortie : vecteur ligne ou [].
- fun - fonction d'accumulation : handle de fonction (défaut @sum).
- fillval - valeur des positions vides (défaut 0) : un scalaire de la classe de la sortie, ou une cellule scalaire pour une sortie en cellules.
- issparse - scalaire logique : true retourne un tableau creux (valeurs double ou single, remplissage nul).

## 📤 Argument de sortie

- A - tableau accumulé.

## 📄 Description


<b>accumarray(subs, val)</b> regroupe les éléments de <b>val</b> selon les indices de <b>subs</b> et applique <b>@sum</b> à chaque groupe. 

Chaque ligne de <b>subs</b> désigne la position de sortie ou la valeur correspondante de <b>val</b> est accumulée. 

<b>fun</b> remplace la somme par défaut, et <b>fillval</b> fixe la valeur des positions ne recevant aucune contribution. 

Classe de la sortie : la somme par défaut retourné <b>single</b> pour des valeurs single et <b>double</b> pour toute autre classe (les sommes entières ne saturent pas). Avec <b>fun</b>, la sortie prend la classe des valeurs retournées par <b>fun</b>, qui reçoit chaque groupe avec la classe de <b>val</b> ; chaque appel doit retourner un scalaire de même classe. Une fonction retournant une cellule scalaire donne un tableau de cellules. 

<b>fillval</b> doit avoir la classe de la sortie. Si aucun groupe n'est formé, <b>fun</b> n'est jamais appelée et la sortie prend la classe de <b>fillval</b> (double par défaut).

## 💡 Exemple



```matlab
accumarray([1;2;1;3], [10;20;30;40])
accumarray([1;1;2], [3;5;7], [], @max)
class(accumarray([1;2;1], single([1;2;3])))
accumarray([1;2;1], int8([1;2;3]), [], @max)
```


## 🔗 Voir aussi

[sum](../data_analysis/sum.md), [unique](../data_analysis/unique.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
