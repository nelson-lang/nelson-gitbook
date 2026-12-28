# realpow

Puissance élément par élément avec résultat réel.

## 📝 Syntaxe

- Z = realpow(X, Y)

## 📥 Argument d'entrée

- X - Valeurs réelles de base.
- Y - Valeurs réelles d'exposant.

## 📤 Argument de sortie

- Z - résultat de X .^ Y lorsque toutes les valeurs sont réelles.

## 📄 Description


<b>realpow</b> calcule les puissances élément par élément et retourne une erreur si une entrée ou le résultat est complexe. 

<b>X</b> et <b>Y</b> doivent avoir des tailles compatibles pour la puissance élément par élément.

## 💡 Exemple



```matlab
X = -2 * ones(3, 3);
Y = pascal(3);
Z = realpow(X, Y)
```


## 🔗 Voir aussi

[power](../../operators/power.md), [sqrt](../../elementary_functions/2_elementary_math/sqrt.md), [log](../../elementary_functions/2_elementary_math/log.md), [nthroot](../../elementary_functions/2_elementary_math/nthroot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
