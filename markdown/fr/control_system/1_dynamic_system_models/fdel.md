# fdel

Retire des fréquences d'une réponse en fréquence.

## 📝 Syntaxe

- g = fdel(f, frequency)

## 📥 Argument d'entrée

- f - modèle frd.
- frequency - fréquences à retirer, dans l'unité du modèle.

## 📤 Argument de sortie

- g - modèle frd.

## 📄 Description


Pour chaque valeur, <b>fdel</b> retire la fréquence du modèle la plus proche.

## 💡 Exemple



```matlab
f = frd(1:5, 1:5);
g = fdel(f, [2 4]);
g.Frequency
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [fcat](../../control_system/1_dynamic_system_models/fcat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
