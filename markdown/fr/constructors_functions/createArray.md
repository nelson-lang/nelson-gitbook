# createArray

Crée un tableau rempli d'une valeur.

## 📝 Syntaxe

- A = createArray(n)
- A = createArray(sz1, ..., szN)
- A = createArray(sz)
- A = createArray(..., classname)
- A = createArray(..., 'like', p)
- A = createArray(..., 'FillValue', v)

## 📥 Argument d'entrée

- n, sz1, ..., szN, sz - taille : n donne n x n, une liste de tailles ou un vecteur de taille. Les tailles négatives deviennent 0.
- classname - classe du résultat : une classe numérique, <b>'logical'</b>, <b>'char'</b>, <b>'string'</b> ou <b>'cell'</b>.
- p - prototype donné avec <b>'like'</b> : le résultat a sa classe, sa complexité et son emplacement gpuArray.
- FillValue - valeur de chaque élément. Par défaut : 0, <b>false</b>, <b>char(0)</b>, une chaîne manquante ou une cellule vide.

## 📤 Argument de sortie

- A - le nouveau tableau.

## 📄 Description


<b>A = createArray(sz)</b> renvoie un tableau de zéros de taille <b>sz</b>. 

La classe vient de <b>classname</b>, du prototype donné avec <b>'like'</b>, ou sinon de <b>FillValue</b>. Quand une classe est donnée, <b>FillValue</b> y est converti, avec saturation pour les classes entières.

## 💡 Exemple



```matlab
createArray(2, 3)
createArray(1, 3, 'int8', 'FillValue', 300)
createArray(1, 2, 'FillValue', "x")
```


## 🔗 Voir aussi

[zeros](../constructors_functions/zeros.md), [ones](../constructors_functions/ones.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
