# timeseries.getdatasamples

Renvoie les échantillons de données par indice.

## 📝 Syntaxe

- data = getdatasamples(ts, indices)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- indices - Indices d'échantillons.

## 📤 Argument de sortie

- data - Échantillons de données extraits.

## 📄 Description


<b>getdatasamples</b> Extrait les valeurs de données pour les indices d'échantillons demandes sans renvoyer d'enveloppe timeseries.

## 💡 Exemple


```matlab
ts = timeseries([10; 20; 30], [1; 2; 3]);
getdatasamples(ts, [1 3])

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
