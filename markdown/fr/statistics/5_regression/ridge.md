# ridge

Régression ridge.

## 📝 Syntaxe

- B = ridge(y, X, k)
- B = ridge(y, X, k, scaled)

## 📄 Description


<b>ridge</b> retourne les coefficients de modèles de régression ridge du vecteur réponse <b>y</b> sur la matrice de prédicteurs <b>X</b>. 

Les prédicteurs sont centrés et réduits avant l'ajustement. Si <b>scaled</b> vaut <b>0</b>, les coefficients sont ramenés à l'échelle d'origine des prédicteurs et une ligne d'interception est incluse.

## 💡 Exemple



```matlab
y = [1; 2.1; 2.9; 4.2; 5.1; 5.9];
X = [(1:6)' [2; 1; 4; 3; 7; 6]];
B = ridge(y, X, [0 0.5 2])
```


## 🔗 Voir aussi

[regress](../../statistics/5_regression/regress.md), [robustfit](../../statistics/5_regression/robustfit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
