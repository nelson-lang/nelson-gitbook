# regexpi

Recherche par expression régulière sans tenir compte de la casse.

## 📝 Syntaxe

- out = regexpi(str, expression)
- out = regexpi(str, expression, outkey)

## 📥 Argument d'entrée

- str - texte à analyser.
- expression - expression régulière.

## 📤 Argument de sortie

- out - résultat de la recherche.

## 📄 Description


<b>regexpi</b> est équivalent à <b>regexp</b> avec la recherche insensible à la casse par défaut.

## 💡 Exemple



```matlab

regexpi('ABC abc', 'abc', 'match')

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
