# fitctree

Ajuste un arbre de décision de classification.

## 📝 Syntaxe

- mdl = fitctree(X, Y)
- mdl = fitctree(X, Y, Name, Value)
- label = predict(mdl, Xnew)
- [label, score, cost, node] = predict(mdl, Xnew)

## 📄 Description


<b>fitctree</b> crée un objet <b>ClassificationTree</b> à partir des prédicteurs numériques <b>X</b> et des étiquettes de classe <b>Y</b>. 

Les arguments nom-valeur incluent <b>ClassNames</b>, <b>Prior</b>, <b>SplitCriterion</b>, <b>MaxNumSplits</b>, <b>MinLeafSize</b> et <b>MinParentSize</b>. Les prédicteurs numériques sont séparés par tests binaires de seuil. La prédiction retourne les scores de classe des feuilles.

## 💡 Exemple



```matlab
X = [0 0; 0 1; 1 0; 1 1; 5 5; 5 6; 6 5; 6 6];
Y = [1; 1; 1; 1; 2; 2; 2; 2];
mdl = fitctree(X, Y);
[label, score] = predict(mdl, [0.2 0.1; 5.2 5.1])
```


## 🔗 Voir aussi

[fitcknn](../../statistics/6_classification/fitcknn.md), [fitcnb](../../statistics/6_classification/fitcnb.md), [fitcdiscr](../../statistics/6_classification/fitcdiscr.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
