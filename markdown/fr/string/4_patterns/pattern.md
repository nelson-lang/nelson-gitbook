# pattern

Objet de motif de texte.

## 📝 Syntaxe

- R = pattern(...)

## 📄 Description


<b>pattern</b> Objet de motif de texte. 

Les motifs peuvent être rangés dans un tableau : <b>p(i)</b> lit des éléments, <b>p(i) = value</b> les remplace par un motif ou un texte, et <b>p(i) = []</b> les supprime.

## 💡 Exemple



```matlab
pat = pattern("abc"); extract("123abc456", pat)
```


## 🔗 Voir aussi

[digitsPattern](../../string/4_patterns/digitsPattern.md), [lettersPattern](../../string/4_patterns/lettersPattern.md), [alphanumericsPattern](../../string/4_patterns/alphanumericsPattern.md), [optionalPattern](../../string/4_patterns/optionalPattern.md), [regexpPattern](../../string/5_regular_expressions/regexpPattern.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
