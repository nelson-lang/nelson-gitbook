# regexprep

Remplace du texte avec une expression régulière.

## 📝 Syntaxe

- newStr = regexprep(str, expression, replace)
- newStr = regexprep(..., option)

## 📥 Argument d'entrée

- str - texte d'entrée.
- expression - expression régulière.
- replace - texte de remplacement. Les jetons $1 et $& sont acceptés.

## 📤 Argument de sortie

- newStr - texte après remplacement.

## 📄 Description


<b>regexprep</b> remplace les occurrences trouvées par une expression régulière.

## 💡 Exemple



```matlab

regexprep('a1 b2', '(\w)(\d)', '$2-$1')

```


## 🔗 Voir aussi

[regexp](../../string/5_regular_expressions/regexp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.17.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
