# frd

Modèle de réponse en fréquence.

## 📝 Syntaxe

- f = frd(response, frequency)
- f = frd(response, frequency, Ts)
- f = frd(..., propertyName, propertyValue)
- f = frd(sys, frequency)
- f = frd(sys, frequency, frequencyUnit)

## 📥 Argument d'entrée

- response - réponse à chaque fréquence : vecteur, ou tableau de taille sorties par entrées par fréquences.
- frequency - vecteur de fréquences réelles distinctes.
- Ts - période d'échantillonnage, 0 (par défaut) pour un modèle à temps continu.
- sys - modèle tf, ss ou zpk.
- frequencyUnit - 'rad/TimeUnit' (par défaut), 'cycles/TimeUnit', 'rad/s', 'Hz', 'kHz', 'MHz', 'GHz' ou 'rpm'.

## 📤 Argument de sortie

- f - modèle frd.

## 📄 Description


<b>frd</b> crée un modèle à partir d'une réponse mesurée à certaines fréquences, ou de la réponse d'un autre modèle. 

Les propriétés <b>ResponseData</b>, <b>Frequency</b> et <b>FrequencyUnit</b> contiennent les données. Les fréquences sont triées. Les retards sont conservés dans <b>InputDelay</b>, <b>OutputDelay</b> et <b>IODelay</b>, et ne sont pas inclus dans <b>ResponseData</b>. 

Les opérateurs et les fonctions <b>feedback</b>, <b>append</b>, <b>series</b>, <b>parallel</b> et <b>inv</b> acceptent les modèles frd. Un modèle tf, ss ou zpk combiné à un modèle frd est évalué à ses fréquences. Deux modèles frd doivent avoir les mêmes fréquences. 

<b>bode</b>, <b>nyquist</b>, <b>sigma</b>, <b>margin</b>, <b>allmargin</b> et <b>freqresp</b> utilisent les fréquences connues. Les fonctions qui ont besoin des pôles, des zéros ou d'une réponse temporelle provoquent une erreur.

## 💡 Exemple



```matlab
w = logspace(-1, 1, 5);
f = frd(tf(1, [1 1]), w)
g = frd([1, 0.5 - 0.5i, 0.1], [1, 2, 3], 'FrequencyUnit', 'Hz')
h = feedback(f, 2);
h.ResponseData
```


## 🔗 Voir aussi

[frdata](../../control_system/1_dynamic_system_models/frdata.md), [interp](../../control_system/1_dynamic_system_models/interp.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [chgFreqUnit](../../control_system/1_dynamic_system_models/chgFreqUnit.md), [freqresp](../../control_system/3_linear_analysis/freqresp.md), [bode](../../control_system/3_linear_analysis/bode.md), [tf](../../control_system/1_dynamic_system_models/tf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
