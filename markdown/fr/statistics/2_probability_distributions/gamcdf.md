# gamcdf

Fonction de répartition gamma

## 📝 Syntaxe

- p = gamcdf(x, a)
- p = gamcdf(x, a, b)
- p = gamcdf(x, a, b, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- a - paramètre de forme positif.
- b - paramètre d'échelle positif, 1 par défaut.

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>gamcdf</b> calculé par défaut les probabilités de queue inférieure gamma et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [0 0.5 1 2 5];
p = gamcdf(x, 2, 3);
q = gamcdf(x, 2, 3, 'upper');
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
