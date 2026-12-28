# hasdelay

Vérifie si un modèle a des retards.

## 📝 Syntaxe

- res = hasdelay(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- res - vrai si le modèle a un retard d'entrée, de sortie, de voie ou interne.

## 📄 Description


Pour un tableau de modèles, <b>res</b> est vrai si au moins un modèle a un retard.

## 💡 Exemple



```matlab
hasdelay(tf(1, [1 1], 'InputDelay', 2))
hasdelay(tf(1, [1 1]))
```


## 🔗 Voir aussi

[hasInternalDelay](../../control_system/1_dynamic_system_models/hasInternalDelay.md), [totaldelay](../../control_system/1_dynamic_system_models/totaldelay.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
