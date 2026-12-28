# periodogram

Estimation de densité spectrale de puissance par périodogramme.

## 📝 Syntaxe

- [Pxx, F] = periodogram(X)
- [Pxx, F] = periodogram(X, WINDOW, NFFT, Fs)
- [Pxx, F] = periodogram(..., FREQRANGE)
- [Pxx, F] = periodogram(..., SPECTRUMTYPE)

## 📥 Argument d'entrée

- X - signal d'entrée.
- WINDOW - vecteur de fenêtre ou longueur.
- NFFT - longueur de FFT.
- Fs - fréquence d'échantillonnage.
- FREQRANGE - "onesided", "twosided", "centered", "half" ou "whole". "half" est traité comme "onesided" et "whole" comme "twosided".
- SPECTRUMTYPE - "psd" ou "power".

## 📤 Argument de sortie

- Pxx - estimation de densité spectrale de puissance ou de spectre de puissance.
- F - vecteur de fréquences.

## 📄 Description


<b>periodogram</b> estime la répartition de puissance d'un signal en fréquence.

## 💡 Exemples



```matlab

[pxx, f] = periodogram(sin((0:127)' * 0.1), [], 128, 10);

```
Tracer l'estimation de la densité spectrale de puissance.

```matlab
periodogram(sin((0:127)' * 0.1), [], 128, 10);
```
<img src="periodogram.svg" align="middle"/>


## 🔗 Voir aussi

[pwelch](../../signal_processing/5_spectral_analysis/pwelch.md), [spectrogram](../../signal_processing/6_time_frequency_analysis/spectrogram.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
