# phasez

Réponse en phase d'un filtre numérique.

## 📝 Syntaxe

- [P, W] = phasez(B, A)
- [P, W] = phasez(B, A, N)
- [P, F] = phasez(B, A, N, Fs)
- [P, W] = phasez(B, A, N, 'whole')
- [P, F] = phasez(B, A, N, Fs, 'whole')

## 📥 Argument d'entrée

- B - coefficients du numérateur.
- A - coefficients du dénominateur.
- N - nombre de fréquences.
- Fs - fréquence d'échantillonnage.

## 📤 Argument de sortie

- P - phase déroulée.
- W, F - vecteur de fréquences.

## 📄 Description


<b>phasez</b> calcule la phase déroulée de la réponse fréquentielle retournée par freqz.

## 💡 Exemple



```matlab

[p, w] = phasez([1 1], 1, 16);

```


## 🔗 Voir aussi

[freqz](../../signal_processing/4_digital_filters/freqz.md), [grpdelay](../../signal_processing/4_digital_filters/grpdelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
