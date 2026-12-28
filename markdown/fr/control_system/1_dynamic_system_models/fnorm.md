# fnorm

Norme d'une réponse en fréquence à chaque fréquence.

## 📝 Syntaxe

- g = fnorm(f)

## 📥 Argument d'entrée

- f - modèle frd.

## 📤 Argument de sortie

- g - modèle frd à une entrée et une sortie.

## 📄 Description


<b>fnorm</b> renvoie la plus grande valeur singulière de la réponse à chaque fréquence.

## 💡 Exemple



```matlab
f = frd(cat(3, [3 0; 0 4], [1 0; 0 2]), [1 2]);
g = fnorm(f)
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [sigma](../../control_system/3_linear_analysis/sigma.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
