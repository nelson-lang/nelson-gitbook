# timeseries.addsample

Ajoute un échantillon a un objet timeseries.

## 📝 Syntaxe

- tsOut = addsample(ts, 'Time', t, 'Data', x)
- tsOut = addsample(ts, 'Time', t, 'Data', x, 'Quality', q)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- t - Temps d'échantillon à ajouter.
- x - Données d'échantillon à ajouter.
- q - Valeur de qualité optionnelle.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec l'échantillon ajouté.

## 📄 Description


<b>addsample</b> Ajoute un échantillon avec des paires nom-valeur. L'ordre des échantillons existants est préservé par l'opération d'ajout.

## 💡 Exemple


```matlab
ts = timeseries([1; 2], [10; 11], 'Name', 'speed');
ts = addsample(ts, 'Time', 12, 'Data', 3);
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
