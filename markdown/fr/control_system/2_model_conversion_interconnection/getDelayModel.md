# getDelayModel

Sépare les retards internes d'un modèle.

## 📝 Syntaxe

- [H, tau] = getDelayModel(sys)
- [A, B1, B2, C1, C2, D11, D12, D21, D22, E, tau] = getDelayModel(sys)

## 📥 Argument d'entrée

- sys - un modèle <b>ss</b>.

## 📤 Argument de sortie

- H - modèle sans retard, avec une entrée et une sortie de plus par retard interne.
- tau - vecteur des retards internes.
- A, ..., E - matrices du modèle sans retard.

## 📄 Description


<b>sys</b> est <b>H</b> dont les dernières sorties sont reliées aux dernières entrées par les retards <b>tau</b>.

## 💡 Exemple



```matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 0.5), 1);
[H, tau] = getDelayModel(sys);
size(H)
tau
```


## 🔗 Voir aussi

[setDelayModel](../../control_system/2_model_conversion_interconnection/setDelayModel.md), [hasInternalDelay](../../control_system/1_dynamic_system_models/hasInternalDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
