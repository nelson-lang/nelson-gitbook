# chgFreqUnit

Change l'unité de fréquence d'une réponse en fréquence.

## 📝 Syntaxe

- g = chgFreqUnit(f, unit)

## 📥 Argument d'entrée

- f - modèle frd.
- unit - 'rad/TimeUnit', 'cycles/TimeUnit', 'rad/s', 'Hz', 'kHz', 'MHz', 'GHz' ou 'rpm'.

## 📤 Argument de sortie

- g - modèle frd.

## 📄 Description


<b>chgFreqUnit</b> convertit les fréquences : le modèle reste le même. Affecter la propriété <b>FrequencyUnit</b> garde au contraire les nombres, et change le modèle.

## 💡 Exemple



```matlab
f = frd([1 2 3], [1 2 3], 'FrequencyUnit', 'Hz');
g = chgFreqUnit(f, 'rad/s');
g.Frequency
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [interp](../../control_system/1_dynamic_system_models/interp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
