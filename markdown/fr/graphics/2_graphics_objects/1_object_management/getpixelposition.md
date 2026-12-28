# getpixelposition

Position d'un objet graphique en pixels.

## 📝 Syntaxe

- position = getpixelposition(h)
- position = getpixelposition(h, recursive)

## 📥 Argument d'entrée

- h - un objet graphique scalaire, ou le numéro d'une figure.
- recursive - un scalaire logique : false (par défaut) pour une position relative au parent, true pour une position relative à la figure.

## 📤 Argument de sortie

- position - un vecteur double 1x4 [gauche bas largeur hauteur] en pixels.

## 📄 Description


<b>position = getpixelposition(h)</b> renvoie la <b>Position</b> de <b>h</b> convertie en pixels, quelles que soient ses <b>Units</b>. La position est relative au parent de <b>h</b>, et le premier pixel du parent vaut 1. L'objet n'est pas modifié. 

<b>position = getpixelposition(h, true)</b> renvoie la position relative à la figure qui contient <b>h</b> : pour chaque conteneur entre <b>h</b> et la figure, ses valeurs gauche et bas (comptées à partir de 1) et l'épaisseur de sa bordure et de son titre sont ajoutées. 

Pour une figure, la position est relative à l'écran. 

Un objet sans <b>Position</b> à quatre éléments exprimée dans <b>Units</b> (une ligne, un texte, la racine) et une entrée vide renvoient [0 0 0 0]. 

L'unité <b>'characters'</b> est une cellule de 7 par 15 points (28/3 par 20 pixels), quelle que soit la police de l'objet.

## 💡 Exemple



```matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'normalized', 'Position', [0.1 0.2 0.5 0.25]);
b = uicontrol(p, 'Units', 'pixels', 'Position', [10 12 60 20]);
getpixelposition(p)
getpixelposition(b)
getpixelposition(b, true)
close(f);
```


## 🔗 Voir aussi

[setpixelposition](../../../graphics/2_graphics_objects/1_object_management/setpixelposition.md), [ancestor](../../../graphics/2_graphics_objects/1_object_management/ancestor.md), [figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [uipanel](../../../graphics/2_graphics_objects/3_ui_controls/uipanel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
