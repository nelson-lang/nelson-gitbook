# isapproxnorm

Détermine l'égalité approchée de tableaux entiers avec une norme.

## 📝 Syntaxe

- TF = isapproxnorm(A, B)
- TF = isapproxnorm(A, B, precision)

## 📥 Argument d'entrée

- A, B - tableaux numériques (double, single, entiers, réels ou complexes, pleins ou creux).
- precision - précision relative : scalaire numérique réel fini positif ou nul, 0 par défaut.

## 📤 Argument de sortie

- TF - scalaire logique : vrai si A et B sont approximativement égaux en tant que tableaux entiers.

## 📄 Description


<b>TF = isapproxnorm(A, B, precision)</b> compare À et B en tant que tableaux entiers et retourne une seule valeur logique. 

A et B sont approximativement égaux si norm(A - B, 'fro') <= précision \* min(norm(A, 'fro'), norm(B, 'fro')). 

Les parties réelles et imaginaires sont contrôlées séparément. Les valeurs NaN, Inf et -Inf doivent être aux mêmes positions dans A et B, puis sont exclues des normes. 

Un grand élément peut absorber une petite erreur sur les autres éléments, contrairement à la comparaison élément par élément de isapprox. 

A et B doivent avoir les mêmes dimensions, sinon le résultat est faux. Deux tableaux vides sont égaux si leurs dimensions sont égales. 

Si A ou B est creux, les deux tableaux doivent avoir la même structure de valeurs non nulles. 

Les valeurs sont converties en double précision avant la comparaison, et les très grandes valeurs sont mises à l'échelle pour que les normes ne débordent pas. Avec une précision de 0, A et B doivent être égaux. 

assert\_isapprox utilise isapproxnorm pour sa comparaison relative.

## 💡 Exemples

Comparaison de tableaux entiers

```matlab
isapproxnorm([1 1e5], [2 1e5], 1e-3)
isapprox([1 1e5], [2 1e5], 'RelativeTolerance', 1e-3)
```
Valeurs spéciales

```matlab
isapproxnorm([1 NaN Inf], [1 NaN Inf], eps)
isapproxnorm([NaN 1], [1 NaN], eps)
```


## 🔗 Voir aussi

[isapprox](../../elementary_functions/7_indexing_dimensions/isapprox.md), [assert_isapprox](../../assert_functions/assert_isapprox.md), [norm](../../elementary_functions/2_elementary_math/norm.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale, reprend la comparaison de tableaux entiers de l'ancien isapprox. |

<!--
## 👤 Auteur

Allan CORNET
-->
