# cconv

Convolution circulaire.

## 📝 Syntaxe

- Y = cconv(A, B)
- Y = cconv(A, B, N)

## 📥 Argument d'entrée

- A, B - vecteurs d'entrée.
- N - longueur de convolution, entière positive.

## 📤 Argument de sortie

- Y - résultat de convolution circulaire.

## 📄 Description


<b>cconv</b> calcule une convolution circulaire à l'aide de FFT.

## 💡 Exemple



```matlab

y = cconv([1 2], [1 1], 2);

```


## 🔗 Voir aussi

[conv](../../data_analysis/conv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
