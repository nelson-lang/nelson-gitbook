# grpdelay

Retard de groupe d'un filtre numérique.

## 📝 Syntaxe

- [Gd, W] = grpdelay(B, A)
- [Gd, W] = grpdelay(B, A, N)
- [Gd, F] = grpdelay(B, A, N, Fs)
- [Gd, W] = grpdelay(B, A, N, 'whole')
- [Gd, F] = grpdelay(B, A, N, 'whole', Fs)

## 📥 Argument d'entrée

- B - coefficients du numérateur.
- A - coefficients du dénominateur.
- N - nombre de fréquences.
- Fs - fréquence d'échantillonnage.

## 📤 Argument de sortie

- Gd - retard de groupe.
- W, F - vecteur de fréquences.

## 📄 Description


<b>grpdelay</b> calcule le retard de groupe à partir de la dérivée fréquentielle de la fonction de transfert.

## 💡 Exemple



```matlab

[gd, w] = grpdelay([1 1], 1, 16);

```


## 🔗 Voir aussi

[phasez](../../signal_processing/4_digital_filters/phasez.md), [freqz](../../signal_processing/4_digital_filters/freqz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
