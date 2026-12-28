# timeseries.setinterpmethod

Définit la méthode d'interpolation.

## 📝 Syntaxe

- tsOut = setinterpmethod(ts, method)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- method - Méthode d'interpolation : linear, zoh ou nearest.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec la méthode d'interpolation définie.

## 📄 Description


<b>setinterpmethod</b> Met à jour ts.DataInfo.Interpolation avec la méthode d'interpolation demandée.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3]);
ts = setinterpmethod(ts, 'zoh');
getinterpmethod(ts)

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
