# cpsd

Estimation de densité spectrale croisée.

## 📝 Syntaxe

- [Pxy, F] = cpsd(X, Y)
- [Pxy, F] = cpsd(X, Y, window, noverlap, nfft, fs)
- [Pxy, F] = cpsd(..., FREQRANGE)

## 📥 Argument d'entrée

- X, Y - signaux d'entrée.
- window - fenêtre d'analyse.
- noverlap - nombre d'échantillons de recouvrement.
- nfft - longueur de FFT.
- fs - fréquence d'échantillonnage.
- FREQRANGE - <code>'onesided'</code>, <code>'twosided'</code>, <code>'centered'</code>, <code>'half'</code> ou <code>'whole'</code>.

## 📤 Argument de sortie

- Pxy - estimation de densité spectrale croisée.
- F - vecteur de fréquences.

## 📄 Description


<b>cpsd</b> estime une densité spectrale croisée en moyennant des segments recouvrants.

## 💡 Exemple



```matlab

[pxy, f] = cpsd(sin((0:63)'), cos((0:63)'), hamming(16), 8, 32, 10, 'twosided');

```


## 🔗 Voir aussi

[pwelch](../../signal_processing/5_spectral_analysis/pwelch.md), [mscohere](../../signal_processing/3_transforms_correlation_modeling/mscohere.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
