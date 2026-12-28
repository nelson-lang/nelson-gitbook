# isproper

Vérifie si un modèle est propre.

## 📝 Syntaxe

- res = isproper(sys)
- [res, sysr] = isproper(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- res - vrai si le modèle est propre.
- sysr - même modèle, sans les états algébriques d'un modèle descripteur.

## 📄 Description


Un modèle est propre quand aucun numérateur n'a un degré supérieur à celui de son dénominateur.

## 💡 Exemple



```matlab
isproper(tf([1 2], [1 3]))
isproper(tf([1 2 3], [1 3]))
```


## 🔗 Voir aussi

[dss](../../control_system/1_dynamic_system_models/dss.md), [order](../../control_system/1_dynamic_system_models/order.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
