# finv

Fonction de répartition inverse F

## 📝 Syntaxe

- x = finv(p, v1, v2)

## 📥 Argument d'entrée

- p - tableau numérique réel : probabilités.
- v1 - tableau numérique réel positif ou scalaire : degrés de liberté du numérateur.
- v2 - tableau numérique réel positif ou scalaire : degrés de liberté du dénominateur.

## 📤 Argument de sortie

- x - valeurs inversés de queue inférieure de la distribution F.

## 📄 Description


<b>finv</b> calcule les probabilités inversés de queue inférieure de la distribution F.

## 💡 Exemple



```matlab
p = [0.025 0.5 0.975];
x = finv(p, 5, 20);
```


## 🔗 Voir aussi

[fcdf](../../statistics/2_probability_distributions/fcdf.md), [fpdf](../../statistics/2_probability_distributions/fpdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
