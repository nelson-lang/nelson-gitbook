# decimate

Filtre passe-bas puis sous-échantillonne un vecteur.

## 📝 Syntaxe

- Y = decimate(X, Q)
- Y = decimate(X, Q, N)
- Y = decimate(X, Q, N, 'iir')
- Y = decimate(X, Q, N, 'fir')

## 📥 Argument d'entrée

- X - vecteur d'entrée non vide.
- Q - facteur entier de décimation strictement supérieur à un.
- N - ordre du filtre. L'ordre par défaut vaut 8 en mode IIR et 30 en mode FIR.

## 📤 Argument de sortie

- Y - vecteur décimé.

## 📄 Description


<b>decimate</b> applique un filtre passe-bas anti-repliement puis conserve un échantillon sur Q. Le mode par défaut utilise un filtre IIR de Chebyshev type I avec filtrage aller-retour a phase nulle. Le mode <b>'fir'</b> utilise un filtre passe-bas FIR fenêtre et compense son délai avant le sous-échantillonnage.

## 💡 Exemple



```matlab

y = decimate(1:20, 2, 4, 'fir');

```


## 🔗 Voir aussi

[downsample](../../signal_processing/1_signal_generation_preprocessing/downsample.md), [resample](../../signal_processing/1_signal_generation_preprocessing/resample.md), [upfirdn](../../signal_processing/1_signal_generation_preprocessing/upfirdn.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
