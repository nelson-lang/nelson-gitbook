# istft

Transformée de Fourier court terme inverse.

## 📝 Syntaxe

- X = istft(S)
- X = istft(S, Fs)
- X = istft(S, Fs, 'Window', window, 'OverlapLength', overlap, 'FFTLength', nfft)
- X = istft(..., 'FrequencyRange', range)

## 📥 Argument d'entrée

- S - matrice de transformée court terme.
- Fs - fréquence d'échantillonnage acceptée pour compatibilité d'API.
- window - fenêtre de synthèse.
- overlap - longueur de recouvrement. Elle doit être inférieure à la longueur de la fenêtre.
- nfft - longueur FFT. Elle doit être supérieure ou égale à la longueur de la fenêtre.
- range - plage de fréquences de S : 'centered', 'twosided' ou 'onesided'.

## 📤 Argument de sortie

- X - vecteur temporel reconstruit.

## 📄 Description


<b>istft</b> reconstruit un vecteur temporel depuis des spectres court terme par FFT inverse et normalisation par recouvrement-addition.

## 💡 Exemple



```matlab

x = sin((0:31)' * 0.2);
[s, f, t] = stft(x, 10, 'Window', hamming(8), 'OverlapLength', 4, 'FFTLength', 16, 'FrequencyRange', 'onesided');
y = istft(s, 10, 'Window', hamming(8), 'OverlapLength', 4, 'FFTLength', 16, 'FrequencyRange', 'onesided');

```


## 🔗 Voir aussi

[stft](../../signal_processing/6_time_frequency_analysis/stft.md), [spectrogram](../../signal_processing/6_time_frequency_analysis/spectrogram.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
