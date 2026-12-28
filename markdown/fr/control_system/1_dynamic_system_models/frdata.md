# frdata

Données d'un modèle de réponse en fréquence.

## 📝 Syntaxe

- [response, frequency, Ts] = frdata(f)
- response = frdata(f, 'v')

## 📥 Argument d'entrée

- f - modèle frd.
- 'v' - renvoie un vecteur colonne pour un modèle à une entrée et une sortie.

## 📤 Argument de sortie

- response - réponse à chaque fréquence, sans les retards.
- frequency - vecteur colonne des fréquences.
- Ts - période d'échantillonnage.

## 📄 Description


<b>frdata</b> renvoie la réponse, les fréquences et la période d'échantillonnage d'un modèle frd.

## 💡 Exemple



```matlab
f = frd([1 2 3], [10 20 30]);
[response, frequency] = frdata(f, 'v')
```


## 🔗 Voir aussi

[frd](../../control_system/1_dynamic_system_models/frd.md), [tfdata](../../control_system/1_dynamic_system_models/tfdata.md), [ssdata](../../control_system/1_dynamic_system_models/ssdata.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
