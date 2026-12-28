# timeseries.uminus

Change le signe des données timeseries.

## 📝 Syntaxe

- tsOut = uminus(ts)
- tsOut = -ts

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.

## 📤 Argument de sortie

- tsOut - Objet timeseries de sortie dont le signe des données est changé.

## 📄 Description


<b>uminus</b> Change le signe de la propriété Data et préserve le temps et les métadonnées.

## 💡 Exemple


```matlab
ts = timeseries([1; -2], [1; 2]);
out = -ts;
out.Data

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
