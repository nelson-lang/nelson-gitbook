# jbtest

Test de normalité de Jarque-Bera.

## 📝 Syntaxe

- h = jbtest(x)
- h = jbtest(x, alpha)
- h = jbtest(x, alpha, mctol)
- [h, p, jbstat, critval] = jbtest(...)

## 📄 Description


<b>jbtest</b> effectue un test de normalité de Jarque-Bera avec moyenne et variance inconnues. Les observations <b>NaN</b> sont omises. 

L'argument optionnel <b>alpha</b> définit le niveau de signification. L'argument optionnel <b>mctol</b> est accepté pour la compatibilité de syntaxe; cette implémentation utilise l'approximation déterministe du chi-carré.

## 💡 Exemple



```matlab
x = [1 2 3 4 5];
[h, p, jbstat, critval] = jbtest(x)
```


## 🔗 Voir aussi

[chi2gof](../../statistics/3_hypothesis_tests/chi2gof.md), [kstest](../../statistics/3_hypothesis_tests/kstest.md), [normcdf](../../statistics/2_probability_distributions/normcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
