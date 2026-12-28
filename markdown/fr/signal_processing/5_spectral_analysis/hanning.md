# hanning

Fonction de compatibilité pour la fenêtre de Hann.

## 📝 Syntaxe

- w = hanning(n)
- w = hanning(n, option)

## 📥 Argument d'entrée

- n - Longueur de la fenêtre.
- option - 'symmetric' ou 'periodic'.

## 📤 Argument de sortie

- w - Vecteur colonne contenant la fenêtre.

## 📄 Description


<b>hanning</b> retourne la même fenêtre que <b>hann</b>.

## 💡 Exemple



```matlab
w = hanning(6, 'periodic')
```


## 🔗 Voir aussi

[hann](../../signal_processing/5_spectral_analysis/hann.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
