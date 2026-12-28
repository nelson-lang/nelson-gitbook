# unidcdf

Fonction de répartition uniforme discrète

## 📝 Syntaxe

- p = unidcdf(x, n)

## 📥 Argument d'entrée

- x - tableau numérique réel.
- n - scalaire entier positif ou tableau : valeur maximale.

## 📤 Argument de sortie

- p - probabilités cumulées.

## 📄 Description


<b>unidcdf</b> calcule les probabilités cumulées de la loi uniforme discrète sur les entiers de 1 a <b>n</b>.

## 💡 Exemple



```matlab
x = 0:6;
p = unidcdf(x, 5);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
