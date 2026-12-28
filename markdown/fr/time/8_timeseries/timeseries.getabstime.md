# timeseries.getabstime

Renvoie les temps d'échantillon absolus.

## 📝 Syntaxe

- times = getabstime(ts)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.

## 📤 Argument de sortie

- times - Temps d'échantillon absolus sous forme de chaînes de date.

## 📄 Description


<b>getabstime</b> Convertit les temps d'échantillon numériques en chaînes de date absolue avec TimeInfo.StartDate et TimeInfo.Units.

## 💡 Exemple


```matlab
ts = timeseries([1; 2], [0; 1]);
ts = setabstime(ts, '01-Jan-2024');
getabstime(ts)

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
