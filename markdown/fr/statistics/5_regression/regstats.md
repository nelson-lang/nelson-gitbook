# regstats

Statistiques de diagnostic de régression.

## 📝 Syntaxe

- stats = regstats(y, X)
- stats = regstats(y, X, modelspec)
- stats = regstats(y, X, modelspec, StatNames)

## 📄 Description


<b>regstats</b> ajuste un modèle de régression linéaire du vecteur réponse <b>y</b> sur la matrice de prédicteurs <b>X</b> et retourne des statistiques de diagnostic dans une structure. 

Le modèle inclut une constante par défaut. Les specifications de modèle supportées sont <b>linear</b>, <b>additive</b>, <b>interactions</b>, <b>quadratic</b>, <b>purequadratic</b>, un degré entier positif ou une matrice numérique d'exposants de termes. 

<b>StatNames</b> peut être <b>all</b>, un scalaire texte ou un tableau cellulaire de noms. Les noms supportés incluent <b>Q</b>, <b>R</b>, <b>beta</b>, <b>covb</b>, <b>yhat</b>, <b>r</b>, <b>mse</b>, <b>rsquare</b>, <b>adjrsquare</b>, <b>leverage</b>, <b>hatmat</b>, <b>s2\_i</b>, <b>beta\_i</b>, <b>standres</b>, <b>studres</b>, <b>dfbetas</b>, <b>dffit</b>, <b>dffits</b>, <b>covratio</b>, <b>cookd</b>, <b>tstat</b>, <b>fstat</b> et <b>dwstat</b>.

## 💡 Exemples



```matlab
X = [1 5; 2 4; 3 6; 4 8; 5 7; 6 9];
y = [3.2; 4.1; 5.9; 7.8; 8.4; 10.2];
stats = regstats(y, X, 'linear', {'beta', 'rsquare', 'tstat'})
```


```matlab
X = [1 5; 2 4; 3 6; 4 8; 5 7; 6 9];
y = [3.2; 4.1; 5.9; 7.8; 8.4; 10.2];
stats = regstats(y, X, 'interactions', {'yhat', 'r'})
```


## 🔗 Voir aussi

[regress](../../statistics/5_regression/regress.md), [robustfit](../../statistics/5_regression/robustfit.md), [ridge](../../statistics/5_regression/ridge.md), [lasso](../../statistics/5_regression/lasso.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
