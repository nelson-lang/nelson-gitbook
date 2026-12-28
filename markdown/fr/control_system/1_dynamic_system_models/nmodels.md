# nmodels

Nombre de modèles.

## 📝 Syntaxe

- n = nmodels(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- n - nombre de modèles.

## 📄 Description


<b>nmodels(sys)</b> renvoie le nombre de modèles du tableau <b>sys</b>, ou 1 pour un modèle seul.

## 💡 Exemple



```matlab
n = nmodels(stack(1, tf(1, [1 1]), tf(2, [1 2])))
```


## 🔗 Voir aussi

[order](../../control_system/1_dynamic_system_models/order.md), [islti](../../control_system/1_dynamic_system_models/islti.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
