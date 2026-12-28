# hasInternalDelay

Vérifie si un modèle a des retards internes.

## 📝 Syntaxe

- res = hasInternalDelay(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- res - vrai si le modèle a des retards internes.

## 📄 Description


Les retards internes apparaissent dans les modèles <b>ss</b>, par exemple quand une boucle avec un retard est fermée.

## 💡 Exemple



```matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 1), 1);
hasInternalDelay(sys)
```


## 🔗 Voir aussi

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [getDelayModel](../../control_system/2_model_conversion_interconnection/getDelayModel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
