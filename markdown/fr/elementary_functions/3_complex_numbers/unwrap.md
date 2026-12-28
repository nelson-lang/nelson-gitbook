# unwrap

Corrige les angles de phase pour supprimer les sauts.

## 📝 Syntaxe

- q = unwrap(p)
- q = unwrap(p, tol)
- q = unwrap(p, tol, dim)

## 📥 Argument d'entrée

- p - un vecteur ou une matrice réelle d'angles de phase en radians.
- tol - tolérance de saut, pi par défaut. Un saut supérieur à tol est corrige en ajoutant un multiple de 2\*pi.
- dim - dimension le long de laquelle opérer ; par défaut la première dimension de taille différente de 1.

## 📤 Argument de sortie

- q - les angles de phase dont les sauts de plus de tol ont été supprimés, de même taille et classe que <b>p</b>.

## 📄 Description


<b>unwrap</b> corrige les angles de phase en radians de <b>p</b> en ajoutant des multiples de 2\*pi lorsque le saut entre éléments consécutifs est supérieur à <b>tol</b> (pi par défaut). 

Pour une matrice, chaque colonne est traitée indépendamment sauf si une dimension est donnée.

## 💡 Exemple



```matlab
q = unwrap([0 3*pi/2 3*pi])

```


## 🔗 Voir aussi

[angle](../../elementary_functions/3_complex_numbers/angle.md), [mod](../../elementary_functions/2_elementary_math/mod.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
