# vectorize

Insère des opérateurs élément par élément dans une expression texte.

## 📝 Syntaxe

- s = vectorize(expr)

## 📥 Argument d'entrée

- expr - Expression sous forme de texte.

## 📤 Argument de sortie

- s - Expression vectorisée sous forme de texte.

## 📄 Description


<b>vectorize</b> préfixe les opérateurs puissance, multiplication et division par des points lorsque nécessaire.

## 💡 Exemple



```matlab
s = vectorize('x^2 + y*z')
```


## 🔗 Voir aussi

[str2func](../function_handle/str2func.md), [func2str](../function_handle/func2str.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
