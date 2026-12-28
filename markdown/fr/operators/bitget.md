# bitget

Retourne des bits sélectionnés.

## 📝 Syntaxe

- C = bitget(A, bit)
- C = bitget(A, bit, assumedtype)

## 📥 Argument d'entrée

- A - Tableau entier, ou tableau double avec valeurs entières positives.
- bit - Position de bit entière positive.
- assumedtype - Nom de type entier utilisé pour une entrée double.

## 📤 Argument de sortie

- C - Tableau contenant des valeurs zéro ou un.

## 📄 Description


<b>C = bitget(A, bit)</b> retourne la valeur du bit sélectionne pour chaque élément de <b>A</b>.

## 💡 Exemple



```matlab
R = bitget(uint8([1 2 3]), 1)
```


## 🔗 Voir aussi

[bitand](../operators/bitand.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
