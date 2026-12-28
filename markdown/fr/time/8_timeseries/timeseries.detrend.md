# timeseries.detrend

Supprime une tendance des données timeseries.

## 📝 Syntaxe

- tsOut = detrend(ts)
- tsOut = detrend(ts, 'constant')

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- option - Mode detrend optionnel.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie sans tendance.

## 📄 Description


<b>detrend</b> Applique detrend aux données numériques et préserve l'axe temporel et les métadonnées.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [1; 2; 3]);
ts = detrend(ts, 'constant');
ts.Data

```


## 🔗 Voir aussi

[timeseries](../../time/8_timeseries/timeseries.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
