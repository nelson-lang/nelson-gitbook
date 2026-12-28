# allmargin

Marges de gain, de phase et de retard.

## 📝 Syntaxe

- S = allmargin(L)
- S = allmargin(mag, phase, w)
- S = allmargin(mag, phase, w, Ts)

## 📥 Argument d'entrée

- L - modèle en boucle ouverte.
- mag, phase, w - gain (valeur absolue), phase en degrés et pulsations de la réponse en boucle ouverte.
- Ts - période d'échantillonnage.

## 📤 Argument de sortie

- S - structure contenant toutes les marges.

## 📄 Description


<b>S</b> a les champs <b>GainMargin</b>, <b>GMFrequency</b>, <b>PhaseMargin</b>, <b>PMFrequency</b>, <b>DelayMargin</b>, <b>DMFrequency</b> et <b>Stable</b>. <b>Stable</b> vaut 1 quand la boucle fermée par un retour négatif unitaire est stable, 0 quand elle ne l'est pas, et <b>NaN</b> quand ce n'est pas connu. 

Les marges de gain sont des valeurs absolues, les marges de phase sont en degrés, et les marges de retard sont dans l'unité de temps du modèle, ou en nombre d'échantillons en temps discret.

## 💡 Exemple



```matlab
S = allmargin(tf(4, [1 3 3 1]))
```


## 🔗 Voir aussi

[margin](../../control_system/3_linear_analysis/margin.md), [bode](../../control_system/3_linear_analysis/bode.md), [isstable](../../signal_processing/4_digital_filters/isstable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
