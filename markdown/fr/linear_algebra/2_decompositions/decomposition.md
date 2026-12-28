# decomposition

Décomposition d'une matrice pour résoudre plusieurs systèmes linéaires.

## 📝 Syntaxe

- D = decomposition(A)
- D = decomposition(A, type)
- D = decomposition(A, type, 'upper')
- D = decomposition(A, type, 'lower')
- D = decomposition(..., 'CheckCondition', tf)

## 📥 Argument d'entrée

- A - matrice, double ou single.
- type - 'auto' (par défaut), 'lu', 'qr', 'chol', 'triangular' ou 'diagonal'.
- 'upper' ou 'lower' - partie de A à utiliser avec 'chol' ou 'triangular'.
- tf - false pour ne pas afficher l'avertissement sur les matrices mal conditionnées.

## 📤 Argument de sortie

- D - objet décomposition.

## 📄 Description


<b>decomposition</b> factorise A une seule fois. D\\b et b/D réutilisent ensuite les facteurs, ce qui est plus rapide que A\\b avec de nombreux seconds membres. 

D', -D, D\*c et D/c avec un scalaire c sont pris en charge. <b>isIllConditioned</b> et <b>rcond</b> donnent le conditionnement, et <b>rank</b> le rang d'une décomposition 'qr'.

## 💡 Exemple



```matlab
A = [4 1; 2 3];
D = decomposition(A);
x = D \ [1; 2]
y = D \ [3; 4]
D.Type
```


## 🔗 Voir aussi

[lu](../../linear_algebra/2_decompositions/lu.md), [chol](../../linear_algebra/2_decompositions/chol.md), [qr](../../linear_algebra/2_decompositions/qr.md), [linsolve](../../linear_algebra/1_linear_systems/linsolve.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
