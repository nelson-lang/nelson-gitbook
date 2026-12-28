# istimeseries

Détermine si l entrée est un objet timeseries.

## 📝 Syntaxe

- tf = istimeseries(value)

## 📥 Argument d'entrée

- value - Valeur d entrée.

## 📤 Argument de sortie

- tf - Résultat logique.

## 📄 Description


<b>istimeseries</b> retourne true lorsque l entrée est un objet timeseries.

## 💡 Exemple


```matlab
ts = timeseries([1; 2], [10; 11]);
istimeseries(ts)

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
