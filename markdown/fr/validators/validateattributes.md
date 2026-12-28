# validateattributes

Vérifie les classes et attributs demandes pour un tableau.

## 📝 Syntaxe

- validateattributes(A, classes, attributes)
- validateattributes(A, classes, attributes, argIndex)
- validateattributes(A, classes, attributes, funcName)
- validateattributes(A, classes, attributes, funcName, varName)
- validateattributes(A, classes, attributes, funcName, varName, argIndex)

## 📥 Argument d'entrée

- A - tableau ou objet à vérifier.
- classes - noms de classes acceptés, sous forme de vecteur de caractères, tableau de chaînes ou cellule de vecteurs de caractères.
- attributes - attributs requis, sous forme de cellule ou tableau de chaînes. Les attributs qui demandent une valeur doivent être suivis immédiatement par cette valeur.
- argIndex - entier positif utilisé dans les messages d'erreur pour indiquer la position de l'argument.
- funcName - nom de fonction utilisé dans les identifiants d'erreur générés.
- varName - nom de variable utilisé dans les messages d'erreur générés.

## 📄 Description


<b>validateattributes</b> émet une erreur si <b>A</b> n'appartient pas a au moins une classe demandée ou ne satisfait pas tous les attributs demandes. La fonction ne renvoie aucune sortie lorsque la vérification réussit. 

<b>classes</b> accepte les noms de classes concrètes et les noms de classes personnalisées testés avec <b>isa</b>. Les alias <b>numeric</b>, <b>integer</b> et <b>float</b> sont aussi pris en charge. 

Les attributs de forme pris en charge sont <b>2d</b>, <b>3d</b>, <b>column</b>, <b>row</b>, <b>scalar</b>, <b>scalartext</b>, <b>vector</b>, <b>square</b>, <b>diag</b>, <b>nonempty</b> et <b>nonsparse</b>. 

Les attributs de taille avec valeur sont <b>size</b>, <b>numel</b>, <b>ncols</b>, <b>nrows</b> et <b>ndims</b>. Pour <b>size</b>, utilisez <b>NaN</b> dans une dimension attendue pour ignorer cette dimension. 

Les attributs de valeur pris en charge sont <b>finite</b>, <b>nonnan</b>, <b>binary</b>, <b>even</b>, <b>odd</b>, <b>integer</b>, <b>real</b>, <b>nonnegative</b>, <b>nonpositive</b>, <b>negative</b>, <b>nonzero</b> et <b>positive</b>. 

Les attributs de plage sont <b>></b>, <b>>=</b>, <b><</b> et <b><=</b>. La valeur de comparaison doit suivre le nom de l'attribut. 

Les attributs de monotonie sont <b>decreasing</b>, <b>increasing</b>, <b>nondecreasing</b> et <b>nonincreasing</b>. La monotonie est vérifiée colonne par colonne.

## 💡 Exemples

Vérifier une classe, une forme et des valeurs.

```matlab
validateattributes([1 2 3], {'numeric'}, {'row', 'vector', 'positive'})
```
Vérifier une taille partiellement spécifiée.

```matlab
A = ones(2, 3, 4);
validateattributes(A, {'numeric'}, {'3d', 'size', [2 NaN 4], 'ndims', 3})
```
Vérifier la monotonie colonne par colonne.

```matlab
A = [1 4; 2 4; 3 5];
validateattributes(A, {'numeric'}, {'nondecreasing'})
```
Utiliser la vérification dans un analyseur d'entrées.

```matlab
p = inputParser();
addRequired(p, 'name', @(x) validateattributes(x, {'char'}, {'nonempty'}));
addOptional(p, 'id', 1, @(x) validateattributes(x, {'numeric'}, {'scalar', 'positive'}));
parse(p, 'item', 3);
p.Results
```


## 🔗 Voir aussi

[validatestring](../validators/validatestring.md), [inputParser](../validators/inputParser.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
