# meanfreq

Fréquence moyenne du spectre d'un signal.

## 📝 Syntaxe

- Fmean = meanfreq(X)
- Fmean = meanfreq(X, Fs)
- Fmean = meanfreq(Pxx, F)
- [Fmean, P] = meanfreq(...)

## 📥 Argument d'entrée

- X - signal temporel d'entrée.
- Fs - fréquence d'échantillonnage.
- Pxx, F - estimation de densité spectrale de puissance et vecteur de fréquences associé.

## 📤 Argument de sortie

- Fmean - fréquence moyenne pondérée par la puissance.
- P - puissance utilisée pour la mesure.

## 📄 Description


<b>meanfreq</b> calcule la fréquence moyenne pondérée par la puissance. Les entrées temporelles utilisent un périodogramme a fenêtre rectangulaire de longueur égale à l'entrée.

## 💡 Exemple



```matlab

[f, p] = meanfreq(sin((0:127)' * 0.1), 10);

```


## 🔗 Voir aussi

[medfreq](../../signal_processing/2_measurements_feature_extraction/medfreq.md), [bandpower](../../signal_processing/2_measurements_feature_extraction/bandpower.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
