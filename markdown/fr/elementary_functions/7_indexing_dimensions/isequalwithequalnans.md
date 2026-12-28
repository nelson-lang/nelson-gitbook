# isequalwithequalnans

Compare des tableaux en considérant les valeurs NaN comme égales.

## 📝 Syntaxe

- tf = isequalwithequalnans(A, B)
- tf = isequalwithequalnans(A1, A2, ...)

## 📥 Argument d'entrée

- A - Tableau d'entrée.

## 📤 Argument de sortie

- tf - Scalaire logique.

## 📄 Description


<b>isequalwithequalnans</b> est équivalent à <b>isequaln</b>.

## 💡 Exemple



```matlab
tf = isequalwithequalnans([NaN 1], [NaN 1])
```


## 🔗 Voir aussi

[isequaln](../../elementary_functions/7_indexing_dimensions/isequaln.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
