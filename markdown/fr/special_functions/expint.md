# expint

Intégrale exponentielle.

## 📝 Syntaxe

- Y = expint(X)

## 📥 Argument d'entrée

- X - un tableau réel ou complexe, single ou double.

## 📤 Argument de sortie

- Y - un tableau de la taille et de la classe de <b>X</b>.

## 📄 Description


<b>Y = expint(X)</b> évalue l'intégrale exponentielle <b>E1(x)</b>, intégrale de <b>exp(-t) / t</b> de <b>x</b> à l'infini, prolongée aux valeurs complexes. 

Pour les valeurs réelles négatives, le résultat est complexe avec une partie imaginaire de <b>-pi</b>. <b>expint(0)</b> vaut <b>Inf</b>. 

Une série entière est utilisée près de l'origine et sur le demi-plan gauche, et une fraction continue ailleurs.

## 💡 Exemple



```matlab
expint([0.5 1 2])
expint(-1)
expint(1 + 2i)
```


## 🔗 Voir aussi

[gammainc](../special_functions/gammainc.md), [exp](../elementary_functions/2_elementary_math/exp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
