# medfilt1

Filtre median unidimensionnel.

## 📝 Syntaxe

- Y = medfilt1(X)
- Y = medfilt1(X, N)
- Y = medfilt1(X, N, [], DIM)
- Y = medfilt1(..., NANFLAG, PADDING)

## 📥 Argument d'entrée

- X - signal d'entrée.
- N - longueur de fenêtre.
- DIM - dimension sur laquelle appliquer le filtre.
- NANFLAG - "includenan" ou "omitnan".
- PADDING - "zeropad" ou "truncate".

## 📤 Argument de sortie

- Y - signal filtre par médiane.

## 📄 Description


<b>medfilt1</b> remplace chaque échantillon par une médiane locale.

## 💡 Exemple



```matlab

y = medfilt1([1 9 2 3 4], 3);

```


## 🔗 Voir aussi

[hampel](../../signal_processing/1_signal_generation_preprocessing/hampel.md), [sgolayfilt](../../signal_processing/1_signal_generation_preprocessing/sgolayfilt.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
