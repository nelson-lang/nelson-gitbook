# title

Ajouter un titre.

## 📝 Syntaxe

- title(text)
- title(ax, text)
- title(..., propertyName, propertyValue)
- go = title(...)

## 📥 Argument d'entrée

- text - Texte à afficher : vecteur de caractères, chaîne scalaire, tableau de chaînes ou tableau de cellules.
- ax - Un objet graphique scalaire : conteneur parent, spécifié comme axes.
- propertyName - Une chaîne scalaire ou un vecteur ligne de caractères.
- propertyValue - Une valeur.

## 📤 Argument de sortie

- go - Un objet graphique : type texte.

## 📄 Description


<b>title('text')</b> ajoute un titre aux axes actuels. 

La propriété<b>Visible</b> est héritée du parent si elle n'est pas explicitement définie. 

Dans une vue 3D, le titre se place au-dessus de la boîte de tracé comme en 2D, quelle que soit la caméra. Sa <b>Position</b> en unités de données se trouve dans le plan qui passe par <b>CameraTarget</b> face à la vue ; dans les autres unités, elle donne la même place qu'en 2D.

## 💡 Exemple



```matlab
f = figure();
x = linspace(-1, 1);
y = sin(2*pi*x);
plot(x, y);
title('Unicode ドラゴンボールZ(ゼット)', 'FontSize', 14);
```
<img src="title.svg" align="middle"/>


## 🔗 Voir aussi

[texte](../../../graphics/3_labels_styling/4_labels_annotations/text.md), [xlabel](../../../graphics/3_labels_styling/4_labels_annotations/xlabel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | Version initiale |
| 1.10.0   | La propriété Visible est héritée du parent si elle n'est pas explicitement définie. |

<!--
## 👤 Auteur

Allan CORNET
-->
