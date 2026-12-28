# d2c

Convertit un modèle du temps discret au temps continu.

## 📝 Syntaxe

- sysc = d2c(sysd)
- sysc = d2c(sysd, method)
- sysc = d2c(sysd, 'prewarp', w0)

## 📥 Argument d'entrée

- sysd - Système dynamique en temps discret : modèle LTI.
- method - Méthode de discrétisation : 'zoh', 'foh', 'tustin', 'prewarp', 'matched'
- w0 - fréquence de pré-distorsion.

## 📤 Argument de sortie

- sysc - modèle en temps continu

## 📄 Description


La fonction <b>sysc = d2c(sysd)</b> transforme un modèle de système dynamique en temps discret <b>sysd</b> en un modèle en temps continu, en utilisant un maintien d'ordre zéro sur les entrées. 

Par exemple, vous pouvez utiliser <b>sysc = d2c(sysd, method)</b> pour définir explicitement la méthode de conversion. 

<b>'matched'</b> demande un modèle à une entrée et une sortie.

## 💡 Exemple



```matlab
A = [0.25, 0.5; 0, 0.1];
B = [1; 0];
C = [-1, 0];
sys = ss(A, B, C, 0, 0.2);
sysc = d2c(sys, 'zoh')

```


## 🔗 Voir aussi

[c2d](../../control_system/2_model_conversion_interconnection/c2d.md), [ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
