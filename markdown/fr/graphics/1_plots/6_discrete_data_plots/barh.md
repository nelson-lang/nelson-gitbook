# barh

Diagramme en barres horizontales.

## 📝 Syntaxe

- barh(Y)
- barh(X, Y)
- barh(..., width)
- barh(..., color)
- barh(..., 'grouped')
- barh(..., 'stacked')
- barh(tbl, yvar)
- barh(tbl, xvar, yvar)
- barh(..., propertyName, propertyValue)
- barh(ax, ...)
- b = barh(...)

## 📥 Argument d'entrée

- X - positions des barres : scalaire, vecteur, tableau categorical, tableau de chaînes ou cellule d'étiquettes.
- Y - valeurs des barres : vecteur ou matrice.
- width - largeur des barres, scalaire, 0.8 par défaut.
- color - nom de couleur ou nom court de couleur.
- tbl - table ou timetable contenant les variables tracées.
- xvar - variable de table utilisée pour les positions ou les étiquettes des barres.
- yvar - une ou plusieurs variables numériques de table utilisées pour les valeurs.
- propertyName - nom d'une propriété de l'objet bar.
- propertyValue - valeur d'une propriété de l'objet bar.
- ax - objet axes cible.

## 📤 Argument de sortie

- b - objet graphique bar ou vecteur d'objets graphiques bar.

## 📄 Description


<b>barh</b> crée un diagramme en barres horizontales. Une matrice crée des barres groupées par défaut. Utiliser <b>'stacked'</b> pour empiler les colonnes dans chaque groupe. 

Avec une table, sélectionner une variable pour les étiquettes ou positions et une ou plusieurs variables numériques pour les valeurs.

## 💡 Exemples

Diagramme horizontal depuis un vecteur.

```matlab
f = figure();
y = [3 5 2 7 4];
barh(y);

```
<img src="barh_1.svg" align="middle"/>
Barres horizontales groupées.

```matlab
f = figure();
y = [1 2; 3 4; 5 6];
barh(y, 'grouped');

```
<img src="barh_2.svg" align="middle"/>
Barres horizontales empilées avec valeurs positives et négatives.

```matlab
f = figure();
y = [3 -2 5; -4 1 -3];
barh(y, 'stacked');

```
<img src="barh_3.svg" align="middle"/>


## 🔗 Voir aussi

[bar](../../../graphics/1_plots/6_discrete_data_plots/bar.md), [bar3h](../../../graphics/1_plots/6_discrete_data_plots/bar3h.md).
<!--
## 👤 Auteur

Allan CORNET
-->
