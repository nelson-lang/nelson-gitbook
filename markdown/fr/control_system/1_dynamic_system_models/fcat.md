# fcat

Réunit les fréquences de plusieurs réponses.

## 📝 Syntaxe

- g = fcat(f1, f2, ...)

## 📥 Argument d'entrée

- f1, f2 - modèles frd avec les mêmes voies et la même période d'échantillonnage.

## 📤 Argument de sortie

- g - modèle frd.

## 📄 Description


Le résultat contient toutes les fréquences des modèles, triées, dans l'unité du premier modèle. Une même fréquence dans deux modèles provoque une erreur.

## 💡 Exemple



```matlab
f1 = frd([1 2], [1 2]);
f2 = frd([3 4], [3 4]);
g = fcat(f1, f2)
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [fdel](../../control_system/1_dynamic_system_models/fdel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
