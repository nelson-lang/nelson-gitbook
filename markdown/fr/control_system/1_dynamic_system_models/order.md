# order

Nombre d'états d'un modèle.

## 📝 Syntaxe

- n = order(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- n - nombre d'états.

## 📄 Description


<b>order(sys)</b> renvoie le nombre d'états du modèle <b>sys</b>. Pour un modèle <b>tf</b> ou <b>zpk</b>, c'est le nombre d'états après conversion avec <b>ss</b>. 

Les retards ne sont pas comptés.

## 💡 Exemple



```matlab
sys = tf(1, [1 2 3]);
n = order(sys)
```


## 🔗 Voir aussi

[ss](../../control_system/1_dynamic_system_models/ss.md), [minreal](../../control_system/1_dynamic_system_models/minreal.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
