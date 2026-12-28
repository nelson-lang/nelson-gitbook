# flintmax

Plus grand entier consécutif représentable en virgule flottante.

## 📝 Syntaxe

- R = flintmax()
- R = flintmax('double')
- R = flintmax('single')
- R = flintmax('like', V)

## 📥 Argument d'entrée

- V - un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

## 📤 Argument de sortie

- R - un double ou single.

## 📄 Description


<b>flintmax</b> renvoie le plus grand entier consécutif représentable au format virgule flottante. 

<b>flintmax('like', V)</b> renvoie la valeur pour la classe de <b>V</b> ; un <b>V</b> complexe ou creux donne un résultat complexe ou creux.

## 💡 Exemple



```matlab
flintmax
flintmax('double')
flintmax('like', pi)
flintmax('single')
```


## 🔗 Voir aussi

[intmax](../integer/intmax.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | 'like' conserve la complexité et le caractère creux du prototype. |

<!--
## 👤 Auteur

Allan CORNET
-->
