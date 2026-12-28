# timeseries.idealfilter

Applique un filtre idéal dans le domaine fréquentiel aux données timeseries.

## 📝 Syntaxe

- tsOut = idealfilter(ts, band)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- band - Bande de fréquences a deux éléments.

## 📤 Argument de sortie

- tsOut - Objet timeseries filtre en sortie.

## 📄 Description


<b>idealfilter</b> Filtre les données numériques avec la bande de fréquences idéale demandée et préserve l'axe temporel.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [1; 2; 3]);
ts2 = idealfilter(ts, [0 1]);
size(ts2.Data)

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
