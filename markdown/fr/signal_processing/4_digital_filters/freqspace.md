# freqspace

Espacement fréquentiel pour les réponses en fréquence.

## 📝 Syntaxe

- f = freqspace(n)
- f = freqspace(n, 'whole')
- [f1, f2] = freqspace(n)
- [f1, f2] = freqspace([m n])
- [x, y] = freqspace(..., 'meshgrid')

## 📥 Argument d'entrée

- n - nombre de points : un scalaire positif, ou <b>[m n]</b> pour une réponse 2-D.
- 'whole' - renvoie <b>n</b> points sur tout le cercle unité.
- 'meshgrid' - renvoie des grilles 2-D au lieu de vecteurs.

## 📤 Argument de sortie

- f - fréquences normalisées, 1 étant la fréquence de Nyquist.
- f1, f2 - vecteurs (ou grilles) de fréquences le long des colonnes et des lignes.

## 📄 Description


<b>f = freqspace(n)</b> renvoie <b>(0:floor(n/2)) \* 2/n</b>, et <b>f = freqspace(n, 'whole')</b> renvoie <b>(0:n-1) \* 2/n</b>. 

<b>[f1, f2] = freqspace(n)</b> renvoie des fréquences centrées <b>((0:n-1) - floor(n/2)) \* 2/n</b> pour une réponse 2-D. Avec <b>[m n]</b>, <b>f1</b> a <b>n</b> points et <b>f2</b> a <b>m</b> points.

## 💡 Exemple



```matlab
freqspace(8)
[f1, f2] = freqspace([3 4])
```


## 🔗 Voir aussi

[freqz](../../signal_processing/4_digital_filters/freqz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
