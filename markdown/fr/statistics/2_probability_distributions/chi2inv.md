# chi2inv

Inverse de la fonction de répartition chi-square

## 📝 Syntaxe

- x = chi2inv(p, v)

## 📥 Argument d'entrée

- p - tableau numérique réel de probabilités dans [0,1].
- v - tableau numérique réel positif ou scalaire : degrés de liberté.

## 📤 Argument de sortie

- x - valeurs cumulées inversés.

## 📄 Description


<b>chi2inv</b> calcule l'inverse des probabilités chi-square de queue inférieure.

## 💡 Exemple



```matlab
p = [0.025 0.5 0.975];
x = chi2inv(p, 4);
```


## 🔗 Voir aussi

[chi2cdf](../../statistics/2_probability_distributions/chi2cdf.md), [chi2pdf](../../statistics/2_probability_distributions/chi2pdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
