# absorbDelay

Remplace les retards.

## 📝 Syntaxe

- sysnd = absorbDelay(sysd)
- [sysnd, G] = absorbDelay(sysd)

## 📥 Argument d'entrée

- sysd - modèle avec retards.

## 📤 Argument de sortie

- sysnd - modèle équivalent.
- G - matrice qui donne les états initiaux de <b>sysnd</b> à partir de ceux de <b>sysd</b>, pour un modèle <b>ss</b>.

## 📄 Description


En temps discret, les retards deviennent des pôles en <b>z = 0</b>. En temps continu, les retards d'un modèle <b>ss</b> deviennent des retards internes.

## 💡 Exemple



```matlab
sys = tf(1, [1 0.5], 0.1, 'InputDelay', 2);
absorbDelay(sys)
```


## 🔗 Voir aussi

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [totaldelay](../../control_system/1_dynamic_system_models/totaldelay.md), [pade](../../control_system/2_model_conversion_interconnection/pade.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
