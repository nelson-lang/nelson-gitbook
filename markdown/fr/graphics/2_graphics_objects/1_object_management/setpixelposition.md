# setpixelposition

Définit la position d'un objet graphique en pixels.

## 📝 Syntaxe

- setpixelposition(h, position)
- setpixelposition(h, position, recursive)

## 📥 Argument d'entrée

- h - un objet graphique scalaire, ou le numéro d'une figure. Rien n'est fait pour une valeur vide.
- position - un vecteur réel de quatre éléments [gauche bas largeur hauteur] en pixels.
- recursive - un scalaire logique : false (par défaut) quand la position est relative au parent, true quand elle est relative à la figure.

## 📄 Description


<b>setpixelposition(h, position)</b> définit la <b>Position</b> de <b>h</b> à partir d'une position en pixels relative à son parent, le premier pixel du parent valant 1. Les <b>Units</b> de <b>h</b> sont conservées : <b>Position</b> est stockée convertie dans ces unités. 

<b>setpixelposition(h, position, true)</b> prend une position relative à la figure qui contient <b>h</b> : les valeurs gauche et bas que <b>getpixelposition(parent, true)</b> renvoie pour le conteneur parent sont d'abord soustraites. 

Pour une figure, la position est relative à l'écran. 

Une erreur est levée pour un objet sans <b>Position</b> à quatre éléments, comme une ligne ou la racine.

## 💡 Exemple



```matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'pixels', 'Position', [50 60 300 200]);
b = uicontrol(p, 'Units', 'normalized', 'Position', [0 0 0.5 0.5]);
setpixelposition(b, [21 31 100 40]);
b.Position
getpixelposition(b)
setpixelposition(b, [70 90 100 40], true);
getpixelposition(b)
close(f);
```


## 🔗 Voir aussi

[getpixelposition](../../../graphics/2_graphics_objects/1_object_management/getpixelposition.md), [figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [uipanel](../../../graphics/2_graphics_objects/3_ui_controls/uipanel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
