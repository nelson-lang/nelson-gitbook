# repelem

Répète les éléments d'un tableau.

## 📝 Syntaxe

- B = repelem(V, n)
- B = repelem(V, r)
- B = repelem(A, r, c)

## 📥 Argument d'entrée

- V - vecteur.
- A - matrice.
- n - nombre de répétitions : entier scalaire.
- r, c - nombres de répétitions : entier scalaire ou vecteur.

## 📤 Argument de sortie

- B - résultat : vecteur ou matrice.

## 📄 Description


<b>repelem(V, n)</b> répète chaque élément du vecteur <b>V</b> <b>n</b> fois. 

<b>repelem(V, r)</b> utilise un vecteur <b>r</b> pour répéter l'élément <b>V(i)</b> exactement <b>r(i)</b> fois. 

<b>repelem(A, r, c)</b> répète les lignes de la matrice <b>r</b> fois et les colonnes <b>c</b> fois.

## 💡 Exemple



```matlab
repelem([1 2 3], 2)
repelem([1 2 3], [1 2 3])
```


## 🔗 Voir aussi

[repmat](../1_array_creation_shape/repmat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
