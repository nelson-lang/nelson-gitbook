# sigma

Réponse en valeurs singulières d'un modèle LTI.

## 📝 Syntaxe

- sigma(sys)
- sv = sigma(sys, w)
- [sv, wout] = sigma(sys, w)

## 📥 Argument d'entrée

- sys - Modèle LTI.
- w - Vecteur de fréquences en rad/s.

## 📤 Argument de sortie

- sv - Valeurs singulières pour chaque fréquence.
- wout - Vecteur de fréquences.

## 📄 Description


<b>sigma</b> calcule les valeurs singulières de la réponse fréquentielle.

## 💡 Exemples



```matlab
sys = tf(2, [1 1]); [sv, w] = sigma(sys, [1 2 4])
```
Tracer la réponse fréquentielle en valeurs singulières.

```matlab
sigma(tf(2, [1 1]));
```
<img src="sigma.svg" align="middle"/>


## 🔗 Voir aussi

[freqresp](../../control_system/3_linear_analysis/freqresp.md), [bode](../../control_system/3_linear_analysis/bode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
