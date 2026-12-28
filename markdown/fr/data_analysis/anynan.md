# anynan

Teste si un tableau contient des valeurs NaN.

## 📝 Syntaxe

- tf = anynan(A)

## 📥 Argument d'entrée

- A - un tableau numérique, char ou logique.

## 📤 Argument de sortie

- tf - un scalaire logique : <b>true</b> si <b>A</b> contient au moins un <b>NaN</b>.

## 📄 Description


<b>tf = anynan(A)</b> renvoie <b>true</b> si au moins un élément de <b>A</b> vaut <b>NaN</b>, y compris les valeurs complexes avec une partie <b>NaN</b>. Les tableaux entiers, char et logiques ne contiennent jamais de <b>NaN</b>.

## 💡 Exemple



```matlab
anynan([1 NaN 3])
anynan(int8([1 2]))
```


## 🔗 Voir aussi

[anymissing](../data_analysis/anymissing.md), [isnan](../elementary_functions/7_indexing_dimensions/isnan.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
