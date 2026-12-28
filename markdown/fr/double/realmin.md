# realmin

Plus petit nombre flottant positif.

## 📝 Syntaxe

- R = realmin()
- R = realmin('double')
- R = realmin('single')
- R = realmin('like', p)

## 📥 Argument d'entrée

- p - un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

## 📤 Argument de sortie

- R - un double ou single.

## 📄 Description


<b>realmin</b> renvoie le plus petit nombre flottant positif. 

<b>realmin('like', p)</b> renvoie la valeur pour la classe de <b>p</b> ; un <b>p</b> complexe ou creux donne un résultat complexe ou creux.

## 💡 Exemple



```matlab
realmin
realmin('double')
realmin('single')
```


## 🔗 Voir aussi

[realmax](../double/realmax.md), [intmin](../integer/intmin.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.10.0   | version initiale |
| 2.0.0   | forme 'like' ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
