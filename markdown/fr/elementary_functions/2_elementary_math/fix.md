# fix

Arrondir vers zéro

## 📝 Syntaxe

- C = fix(A)

## 📥 Argument d'entrée

- A - une variable

## 📤 Argument de sortie

- C - résultat de fix.

## 📄 Description


<b>fix</b> renvoie une matrice d'entiers obtenue en arrondissant chaque élément vers zéro. 

Les entrées sparse single et sparse single complexes sont prises en charge. Seules les entrées non nulles stockées sont arrondies et le résultat conserve le stockage sparse.

## 💡 Exemples



```matlab
fix(pi)
```
Arrondi vers zéro d'une matrice sparse single.

```matlab
S = sparse(single([1.2 0; -2.7 3.1]));
C = fix(S)
```


## 🔗 Voir aussi

[floor](../../elementary_functions/2_elementary_math/floor.md), [round](../../elementary_functions/2_elementary_math/round.md), [ceil](../../elementary_functions/2_elementary_math/ceil.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | prise en charge des entrées sparse single et sparse single complexes. |

<!--
## 👤 Auteur

Allan CORNET
-->
