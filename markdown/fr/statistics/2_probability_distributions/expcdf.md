# expcdf

Fonction de répartition exponentielle

## 📝 Syntaxe

- p = expcdf(x)
- p = expcdf(x, mu)
- p = expcdf(x, mu, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- mu - moyenne positive, 1 par défaut.

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>expcdf</b> calculé par défaut les probabilités de queue inférieure exponentielle et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [0 0.5 1 2];
p = expcdf(x, 3);
q = expcdf(x, 3, 'upper');
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
