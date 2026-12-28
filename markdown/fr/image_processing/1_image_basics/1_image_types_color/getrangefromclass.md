# getrangefromclass

Plage d'affichage par défaut d'une classe d'image.

## 📝 Syntaxe

- range = getrangefromclass(I)

## 📥 Argument d'entrée

- I - une image numérique ou logique.

## 📤 Argument de sortie

- range - un vecteur double 1 x 2.

## 📄 Description


<b>range = getrangefromclass(I)</b> renvoie <b>[0 1]</b> pour les images double, single et logiques, et <b>[intmin intmax]</b> de la classe pour les images entières.

## 💡 Exemple



```matlab
getrangefromclass(uint8(1))
getrangefromclass(int16(1))
```


## 🔗 Voir aussi

[intmax](../../../integer/intmax.md), [intmin](../../../integer/intmin.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
