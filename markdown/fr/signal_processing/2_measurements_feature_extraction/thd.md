# thd

Estimation de distorsion harmonique totale.

## 📝 Syntaxe

- D = thd(X)
- D = thd(X, Fs)

## 📥 Argument d'entrée

- X - signal d'entrée.
- Fs - fréquence d'échantillonnage.

## 📤 Argument de sortie

- D - distorsion estimée en décibels.

## 📄 Description


<b>thd</b> estime la distorsion harmonique totale à partir des amplitudes de FFT.

## 💡 Exemple



```matlab

d = thd(sin((0:255)' * 0.1));

```


## 🔗 Voir aussi

[snr](../../signal_processing/2_measurements_feature_extraction/snr.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
