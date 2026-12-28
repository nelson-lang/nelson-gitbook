# timeseries.setuniformtime

Définit un vecteur de temps a pas uniforme.

## 📝 Syntaxe

- tsOut = setuniformtime(ts, 'StartTime', startTime, 'Interval', step, 'Length', n)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- startTime - Temps du premier échantillon.
- step - Pas uniforme entre les échantillons.
- n - Nombre d'échantillons.

## 📤 Argument de sortie

- tsOut - Objet timeseries de sortie avec un vecteur de temps a pas uniforme.

## 📄 Description


<b>setuniformtime</b> Génère un vecteur de temps uniforme à partir des paramètres nom-valeur et l'assigne à l'objet.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3; 4]);
ts = setuniformtime(ts, 'StartTime', 0, 'Interval', 2, 'Length', 4);
ts.Time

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
