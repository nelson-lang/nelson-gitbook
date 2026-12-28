# fselect

Garde certaines fréquences d'une réponse en fréquence.

## 📝 Syntaxe

- g = fselect(f, index)
- g = fselect(f, fmin, fmax)

## 📥 Argument d'entrée

- f - modèle frd.
- index - positions des fréquences gardées.
- fmin, fmax - bornes de l'intervalle gardé, dans l'unité du modèle.

## 📤 Argument de sortie

- g - modèle frd.

## 📄 Description


<b>fselect</b> garde les fréquences aux positions données, ou celles d'un intervalle, bornes comprises.

## 💡 Exemple



```matlab
f = frd(1:5, 1:5);
g = fselect(f, 2, 4);
g.Frequency
h = fselect(f, [1 5]);
h.Frequency
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [fdel](../../control_system/1_dynamic_system_models/fdel.md), [fcat](../../control_system/1_dynamic_system_models/fcat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
