# timeseries.minus

Soustrait des données timeseries.

## 📝 Syntaxe

- tsOut = minus(a, b)
- tsOut = a - b

## 📥 Argument d'entrée

- a - Objet timeseries gauche ou scalaire.
- b - Objet timeseries droit ou scalaire.

## 📤 Argument de sortie

- tsOut - Objet timeseries résultant.

## 📄 Description


<b>minus</b> Soustrait les valeurs de données et préserve l'axe temporel d'une entrée timeseries.

## 💡 Exemple


```matlab
a = timeseries([10; 20], [1; 2]);
b = timeseries([1; 2], [1; 2]);
out = a - b;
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
