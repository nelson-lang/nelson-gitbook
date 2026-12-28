# pade

Approximation rationnelle des retards.

## 📝 Syntaxe

- [num, den] = pade(T, N)
- [A, B, C, D] = pade(T, N)
- sysx = pade(sys, N)
- sysx = pade(sys, NU, NY, NINT)
- pade(T, N)

## 📥 Argument d'entrée

- T - retard.
- N - ordre de l'approximation.
- sys - modèle en temps continu avec retards.
- NU, NY, NINT - ordres pour les retards d'entrée, de sortie, et de voie ou internes.

## 📤 Argument de sortie

- num, den - coefficients de l'approximation.
- A, B, C, D - matrices d'état de l'approximation.
- sysx - modèle sans retard.

## 📄 Description


<b>pade</b> remplace le retard <b>exp(-T\*s)</b> par une fonction rationnelle d'ordre <b>N</b>. Un ordre plus élevé est précis à des fréquences plus hautes, mais un ordre très élevé donne des coefficients mal conditionnés. 

Sans argument de sortie, la réponse indicielle et la phase de l'approximation sont tracées.

## 💡 Exemple



```matlab
[num, den] = pade(0.1, 3)
sysx = pade(tf(1, [1 1], 'InputDelay', 0.5), 2)
```


## 🔗 Voir aussi

[padecoef](../../control_system/2_model_conversion_interconnection/padecoef.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md), [hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
