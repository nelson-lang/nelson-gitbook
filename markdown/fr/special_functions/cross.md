# cross

Produit vectoriel.

## 📝 Syntaxe

- R = cross(A, B)
- R = cross(A, B, dim)

## 📥 Argument d'entrée

- A, B - tableaux numériques.
- dim - scalaire entier positif : Dimension le long de laquelle opérer.

## 📤 Argument de sortie

- R - Produit vectoriel.

## 📄 Description


<b>R = cross(A, B)</b> retourne le produit vectoriel de <b>A</b> et <b>B</b>. 

Quand <b>A</b> et <b>B</b> sont des vecteurs, ils doivent avoir 3 éléments. Le résultat est une colonne quand les deux sont des colonnes, et une ligne sinon. 

Quand <b>A</b> et <b>B</b> sont des tableaux, ils doivent avoir la même taille. Le produit est calculé selon la première dimension de longueur 3, ou selon <b>dim</b>, dont la longueur doit être 3. 

<b>R</b> a la classe des produits des éléments : single quand une entrée est single, la classe entière pour des entrées entières (avec saturation), double pour des entrées logiques ou caractères. Des entrées creuses donnent un résultat creux.

## 📚 Bibliographie

https://en.wikipedia.org/wiki/Cross_product

## 💡 Exemple



```matlab
A = [1 2 3;4 5 6;7 8 9];
B = [9 8 7;6 5 4;3 2 1];
R = cross(A, B)
R = cross(A, B, 2)
```


## 🔗 Voir aussi

[dot](../special_functions/dot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
