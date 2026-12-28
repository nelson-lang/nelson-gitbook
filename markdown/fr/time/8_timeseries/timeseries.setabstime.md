# timeseries.setabstime

Définit la date de début absolue des temps d'échantillon.

## 📝 Syntaxe

- tsOut = setabstime(ts, startDate)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- startDate - Chaîne de date utilisée comme origine temporelle absolue.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec la date de début absolue définie.

## 📄 Description


<b>setabstime</b> Stocke une date de début absolue dans TimeInfo. Les temps d'échantillon numériques restent relatifs à cette date de début.

## 💡 Exemple


```matlab
ts = timeseries([1; 2], [0; 1]);
ts = setabstime(ts, '01-Jan-2024');
ts.TimeInfo.StartDate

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
