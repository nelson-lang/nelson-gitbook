# fir2

Conception de filtre FIR par échantillonnage fréquentiel.

## 📝 Syntaxe

- B = fir2(N, F, M)
- B = fir2(N, F, M, window)

## 📥 Argument d'entrée

- N - ordre du filtre.
- F - points de fréquence normalises.
- M - amplitudes désirées.
- window - vecteur de fenêtre.

## 📤 Argument de sortie

- B - coefficients FIR du numérateur.

## 📄 Description


<b>fir2</b> conçoit un filtre FIR a phase linéaire depuis une réponse fréquentielle arbitraire.

## 💡 Exemple



```matlab

b = fir2(16, [0 0.4 0.6 1], [1 1 0 0]);

```


## 🔗 Voir aussi

[fir1](../../signal_processing/4_digital_filters/fir1.md), [freqz](../../signal_processing/4_digital_filters/freqz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
