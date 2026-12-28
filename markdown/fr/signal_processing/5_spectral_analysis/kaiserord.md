# kaiserord

Paramètres de conception FIR par fenêtre de Kaiser.

## 📝 Syntaxe

- [N, Wn, beta, ftype] = kaiserord(F, A, DEV)
- [N, Wn, beta, ftype] = kaiserord(F, A, DEV, Fs)

## 📥 Argument d'entrée

- F - fréquences limites de bandes.
- A - amplitudes désirées.
- DEV - écarts autorisés.
- Fs - fréquence d'échantillonnage.

## 📤 Argument de sortie

- N - ordre estime du filtre.
- Wn - fréquence de coupure.
- beta - paramètre beta de Kaiser.
- ftype - chaîne de type de filtre.

## 📄 Description


<b>kaiserord</b> estime des paramètres FIR utilisables avec <b>fir1</b> et <b>kaiser</b>.

## 💡 Exemple



```matlab

[n, wn, beta, ftype] = kaiserord([0.2 0.3], [1 0], [0.01 0.001]);

```


## 🔗 Voir aussi

[kaiser](../../signal_processing/5_spectral_analysis/kaiser.md), [fir1](../../signal_processing/4_digital_filters/fir1.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
