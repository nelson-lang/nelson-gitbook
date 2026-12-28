# medfreq

Fréquence médiane du spectre d'un signal.

## 📝 Syntaxe

- Fmed = medfreq(X)
- Fmed = medfreq(X, Fs)
- Fmed = medfreq(Pxx, F)
- [Fmed, P] = medfreq(...)

## 📥 Argument d'entrée

- X - signal temporel d'entrée.
- Fs - fréquence d'échantillonnage.
- Pxx, F - estimation de densité spectrale de puissance et vecteur de fréquences associé.

## 📤 Argument de sortie

- Fmed - fréquence qui divise la puissance spectrale en deux parties égales.
- P - puissance utilisée pour la mesure.

## 📄 Description


<b>medfreq</b> calcule la fréquence médiane avec intégration spectrale rectangulaire et interpolation linéaire entre les bordures de bins.

## 💡 Exemple



```matlab

[f, p] = medfreq(sin((0:127)' * 0.1), 10);

```


## 🔗 Voir aussi

[meanfreq](../../signal_processing/2_measurements_feature_extraction/meanfreq.md), [bandpower](../../signal_processing/2_measurements_feature_extraction/bandpower.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
