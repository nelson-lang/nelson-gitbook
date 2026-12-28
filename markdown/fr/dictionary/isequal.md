# isequal

Détermine si des dictionnaires sont égaux.

## 📝 Syntaxe

- tf = isequal(d1, d2)
- tf = isequal(d1, d2, ..., dN)

## 📥 Argument d'entrée

- d1, d2, ..., dN - objets dictionnaire à comparer.

## 📤 Argument de sortie

- tf - scalaire logique : vrai lorsque tous les dictionnaires contiennent les mêmes associations clé-valeur.

## 📄 Description


<b>tf = isequal(d1, d2)</b> retourne vrai lorsque les deux dictionnaires ont la même configuration et les mêmes associations clé-valeur. 

L'égalité des dictionnaires ne dépend pas de l'ordre d'insertion. Si une clé apparaît plusieurs fois pendant la construction, seule la dernière valeur conservée par le dictionnaire est comparée.

## 💡 Exemple



```matlab
d1 = dictionary([1 2], ["one", "two"]);
d2 = dictionary([2 1], ["two", "one"]);
tf = isequal(d1, d2)
```


## 🔗 Voir aussi

[dictionary](../dictionary/dictionary.md), [entries](../dictionary/entries.md), [isequal](../elementary_functions/7_indexing_dimensions/isequal.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | égalité classdef de dictionary |

<!--
## 👤 Auteur

Allan CORNET
-->
