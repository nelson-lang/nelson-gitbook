# cheb2ord

Ordre minimal pour un filtre Chebyshev type II.

## 📝 Syntaxe

- [N, Wn] = cheb2ord(Wp, Ws, Rp, Rs)

## 📥 Argument d'entrée

- Wp - fréquence limite de bande passante ou paire de fréquences.
- Ws - fréquence limite de bande atténuée ou paire de fréquences.
- Rp - ondulation de bande passante en dB.
- Rs - atténuation de bande atténuée en dB.

## 📤 Argument de sortie

- N - ordre du filtre.
- Wn - fréquence de coupure de bande atténuée pour la conception Chebyshev type II.

## 📄 Description


<b>cheb2ord</b> estime un ordre et une coupure pour la conception Chebyshev type II.

## 💡 Exemple



```matlab

[n, wn] = cheb2ord(0.2, 0.3, 1, 40);

```


## 🔗 Voir aussi

[cheby2](../../signal_processing/4_digital_filters/cheby2.md), [cheb1ord](../../signal_processing/4_digital_filters/cheb1ord.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
