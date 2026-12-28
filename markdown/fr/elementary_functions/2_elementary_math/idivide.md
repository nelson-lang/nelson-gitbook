# idivide

Division entière avec option d'arrondi.

## 📝 Syntaxe

- C = idivide(A, B)
- C = idivide(A, B, opt)

## 📥 Argument d'entrée

- A, B - tableaux entiers (au moins un doit appartenir a une classe entière).
- opt - règle d'arrondi : 'fix' (défaut), 'round', 'floor' ou 'ceil'.

## 📤 Argument de sortie

- C - résultat de la division entière.

## 📄 Description


<b>idivide(A, B)</b> divise <b>A</b> par <b>B</b> et arrondit le résultat vers zéro (<b>'fix'</b>), en conservant la classe entière des entrées. 

Utilisez <b>opt</b> pour choisir une autre règle d'arrondi : <b>'round'</b>, <b>'floor'</b> ou <b>'ceil'</b>.

## 💡 Exemple



```matlab
idivide(int32(7), int32(2))
idivide(int32(7), int32(2), 'ceil')
```


## 🔗 Voir aussi

[mod](../../elementary_functions/2_elementary_math/mod.md), [rem](../../elementary_functions/2_elementary_math/rem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
