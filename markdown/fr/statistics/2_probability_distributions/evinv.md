# evinv

Inverse de la fonction de répartition de la loi extrême value

## 📝 Syntaxe

- x = evinv(p)
- x = evinv(p, mu)
- x = evinv(p, mu, sigma)

## 📥 Argument d'entrée

- p - scalaire ou tableau : probabilités.
- mu - scalaire ou tableau réel : paramètre de position. La valeur par défaut est 0.
- sigma - scalaire ou tableau positif : paramètre d'échelle. La valeur par défaut est 1.

## 📤 Argument de sortie

- x - tableau : valeurs inversés.

## 📄 Description


<b>evinv</b> évalue élément par élément l'inverse de la fonction de répartition de la loi extrême value.

## 💡 Exemple



```matlab
p = [0.1 0.5 0.9];
x = evinv(p, 0, 1);
```


## 🔗 Voir aussi

[evpdf](../../statistics/2_probability_distributions/evpdf.md), [evcdf](../../statistics/2_probability_distributions/evcdf.md), [evrnd](../../statistics/2_probability_distributions/evrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
