# repsys

Répète un modèle.

## 📝 Syntaxe

- rsys = repsys(sys, [M, N])
- rsys = repsys(sys, N)
- rsys = repsys(sys, [M, N, S1, S2, ...])

## 📥 Argument d'entrée

- sys - un modèle LTI.
- M, N - nombres de copies selon les sorties et les entrées.
- S1, S2, ... - nombres de copies selon les dimensions du tableau de modèles.

## 📤 Argument de sortie

- rsys - modèle répété.

## 📄 Description


<b>repsys(sys, [M, N])</b> crée un modèle avec <b>M x N</b> copies de <b>sys</b>. <b>repsys(sys, N)</b> équivaut à <b>repsys(sys, [N, N])</b>.

## 💡 Exemple



```matlab
size(repsys(tf(1, [1 1]), [2 3]))
```


## 🔗 Voir aussi

[stack](../../control_system/1_dynamic_system_models/stack.md), [append](../../control_system/2_model_conversion_interconnection/append.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
