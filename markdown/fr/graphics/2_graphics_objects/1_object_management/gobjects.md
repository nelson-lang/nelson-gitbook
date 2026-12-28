# gobjects

Crée un tableau d'emplacements réservés pour objets graphiques.

## 📝 Syntaxe

- h = gobjects()
- h = gobjects(n)
- h = gobjects(sz)
- h = gobjects(sz1, ..., szN)

## 📥 Argument d'entrée

- n - un entier positif ou nul : donne un tableau n x n.
- sz - un vecteur ligne d'entiers positifs ou nuls : la taille du tableau. Une valeur vide donne un tableau 0 x 0.
- sz1, ..., szN - des scalaires entiers positifs ou nuls : la taille de chaque dimension.

## 📤 Argument de sortie

- h - un tableau de classe nelson.graphics.GraphicsPlaceholder.

## 📄 Description


<b>h = gobjects(...)</b> retourne un tableau rempli d'emplacements réservés (placeholders) pour objets graphiques. C'est l'équivalent graphique de <b>zeros</b> : utilisez-le pour préallouer un tableau qui recevra ensuite des objets graphiques, par exemple dans une boucle. 

<b>gobjects()</b> retourne un tableau 1 x 1. Les tailles suivent les mêmes règles que <b>zeros</b>. 

Un emplacement réservé n'est pas un objet graphique valide : <b>isgraphics</b> et <b>ishandle</b> retournent faux pour lui. Dès que de vrais objets graphiques sont rangés dans le tableau, sa classe devient la classe commune de ses éléments. 

Une taille négative ou non entière, ou un argument de taille qui n'est pas un vecteur ligne, lève l'erreur <b>Nelson:gobjects:invalidDimensions</b>.

## 💡 Exemple



```matlab
f = figure('Visible', 'off');
h = gobjects(1, 3);
class(h)
isgraphics(h)
for k = 1:3
  h(k) = text(0.2, 0.25 * k, sprintf('line %d', k));
end
class(h)
isgraphics(h)
```


## 🔗 Voir aussi

[isgraphics](../../../graphics/2_graphics_objects/1_object_management/isgraphics.md), [ishandle](../../../types/ishandle.md), [zeros](../../../constructors_functions/zeros.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
