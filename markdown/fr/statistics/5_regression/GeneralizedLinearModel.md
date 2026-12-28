# GeneralizedLinearModel

Modèle de régression linéaire généralisée.

## 📝 Syntaxe

- mdl = fitglm(X, y)
- mdl = fitglm(X, y, modelspec)
- yfit = predict(mdl, Xnew)

## 📥 Argument d'entrée

- X - matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
- y - vecteur numérique : réponses, une valeur pour chaque ligne de X.
- Name, Value - arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

## 📤 Argument de sortie

- mdl - objet modèle de régression renvoyé par la fonction d'ajustement.
- yfit - réponses prédites pour de nouvelles observations.

## 📄 Description


GeneralizedLinearModel stocke un modèle linéaire generalise ajuste à partir de prédicteurs et d'une réponse. 

Créez cet objet avec fitglm. Utilisez predict pour évaluer les réponses ajustées pour de nouveaux prédicteurs.

## Fonction(s) utilisée(s)


    fitglm
    predict
  

## 💡 Exemple

Ajuster un modèle linéaire generalise et prédire deux réponses.

```matlab
X = [1 1; 2 1; 3 2; 4 3; 5 3; 6 4];
y = 1 + 2 * X(:,1) - X(:,2);
mdl = fitglm(X, y);
yfit = predict(mdl, [7 4; 8 5])
```


## 🔗 Voir aussi

[predict](../../statistics/5_regression/predict.md), [fitglm](../../statistics/5_regression/fitglm.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
