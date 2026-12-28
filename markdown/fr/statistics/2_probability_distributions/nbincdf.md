# nbincdf

Fonction de répartition binomiale négative

## 📝 Syntaxe

- pout = nbincdf(x, r, p)
- pout = nbincdf(x, r, p, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel : nombre d'échecs.
- r - scalaire positif ou tableau : nombre de succès.
- p - scalaire ou tableau dans l'intervalle [0, 1] : probabilité de succès.

## 📤 Argument de sortie

- pout - probabilités cumulées.

## 📄 Description


<b>nbincdf</b> calcule les probabilités cumulées de la loi binomiale négative.

## 💡 Exemple



```matlab
x = 0:5;
pout = nbincdf(x, 3, 0.4);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
