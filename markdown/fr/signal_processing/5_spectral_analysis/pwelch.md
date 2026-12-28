# pwelch

Estimation spectrale par la méthode de Welch.

## 📝 Syntaxe

- [Pxx, F] = pwelch(X)
- [Pxx, F] = pwelch(X, window, noverlap, NFFT, Fs)
- [Pxx, F] = pwelch(..., FREQRANGE)
- [Pxx, F] = pwelch(..., SPECTRUMTYPE)

## 📥 Argument d'entrée

- X - signal d'entrée.
- window - vecteur de fenêtre ou longueur.
- noverlap - nombre d'échantillons de recouvrement.
- NFFT - longueur de FFT.
- Fs - fréquence d'échantillonnage.
- FREQRANGE - <code>'onesided'</code>, <code>'twosided'</code>, <code>'centered'</code>, <code>'half'</code> ou <code>'whole'</code>.
- SPECTRUMTYPE - <code>'psd'</code> ou <code>'power'</code>.

## 📤 Argument de sortie

- Pxx - estimation spectrale moyennée.
- F - vecteur de fréquences.

## 📄 Description


<b>pwelch</b> estime un spectre en moyennant des périodogrammes de segments recouvrants.

## 💡 Exemples



```matlab

[pxx, f] = pwelch(rand(256, 1), hamming(64), 32, 128, 1, 'centered');

```
Tracer la densité spectrale de puissance par la méthode de Welch.

```matlab
pwelch(sin((0:255)' * 0.1) + 0.5 * sin((0:255)' * 0.4), hamming(64), 32, 128, 1, 'centered');
```
<img src="pwelch.svg" align="middle"/>


## 🔗 Voir aussi

[periodogram](../../signal_processing/5_spectral_analysis/periodogram.md), [cpsd](../../signal_processing/3_transforms_correlation_modeling/cpsd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
