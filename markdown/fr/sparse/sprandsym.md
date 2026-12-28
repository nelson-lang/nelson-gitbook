# sprandsym

Matrice creuse symétrique aléatoire.

## 📝 Syntaxe

- R = sprandsym(S)
- R = sprandsym(n, density)
- R = sprandsym(n, density, rc)
- R = sprandsym(n, density, rc, kind)

## 📥 Argument d'entrée

- n - taille de la matrice.
- density - fraction approximative de valeurs non nulles, dans [0, 1].
- S - une matrice carrée dont le triangle inférieur donne la structure creuse.
- rc - conditionnement réciproque dans (0, 1], ou un vecteur de n valeurs propres positives.
- kind - <b>1</b> (par défaut) ou <b>2</b>.

## 📤 Argument de sortie

- R - une matrice creuse symétrique.

## 📄 Description


<b>R = sprandsym(S)</b> renvoie une matrice symétrique avec la structure du triangle inférieur de <b>S</b> (reflétée) et des valeurs de loi normale. 

<b>R = sprandsym(n, density)</b> renvoie une matrice symétrique n x n avec environ <b>density \* n^2</b> valeurs non nulles de loi normale. 

<b>R = sprandsym(n, density, rc)</b> renvoie une matrice définie positive de conditionnement réciproque <b>rc</b> : les valeurs propres sont réparties géométriquement entre <b>rc</b> et 1 puis mélangées par des rotations planes aléatoires jusqu'à atteindre la densité.

## 💡 Exemple



```matlab
R = sprandsym(6, 0.3);
issymmetric(R)
R = sprandsym(10, 0.2, 1e-2);
cond(full(R))
```


## 🔗 Voir aussi

[sprandn](../sparse/sprandn.md), [sprand](../sparse/sprand.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
