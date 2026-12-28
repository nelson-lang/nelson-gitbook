# realmax

Plus grand nombre flottant positif.

## 📝 Syntaxe

- R = realmax()
- R = realmax('double')
- R = realmax('single')
- R = realmax('like', p)

## 📥 Argument d'entrée

- p - un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

## 📤 Argument de sortie

- R - un double ou single.

## 📄 Description


<b>realmax</b> renvoie le plus grand nombre flottant positif. 

<b>realmax('like', p)</b> renvoie la valeur pour la classe de <b>p</b> ; un <b>p</b> complexe ou creux donne un résultat complexe ou creux.

## 💡 Exemple



```matlab
realmax
realmax('double')
realmax('single')
```


## 🔗 Voir aussi

[intmax](../integer/intmax.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | forme 'like' ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
