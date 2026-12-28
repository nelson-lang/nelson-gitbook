# gco

Objet courant de la figure courante.

## 📝 Syntaxe

- h = gco()

## 📤 Argument de sortie

- h - un objet graphique : l'objet courant, ou [] s'il n'y en a pas.

## 📄 Description


<b>h = gco()</b> retourne la propriété <b>CurrentObject</b> de la figure courante, c'est-à-dire le dernier objet sur lequel l'utilisateur a cliqué dans cette figure. 

Créer un objet n'en fait pas l'objet courant. La propriété peut aussi être modifiée directement, par exemple <b>f.CurrentObject = h</b>. 

<b>gco</b> ne crée jamais de figure. Elle retourne une matrice vide ([]) lorsqu'aucune figure n'existe, lorsque la figure courante n'a pas d'objet courant, lorsque cet objet a été supprimé ou lorsque sa propriété <b>HandleVisibility</b> ne vaut pas 'on'.

## 💡 Exemple



```matlab
f = figure('Visible', 'off');
ax = axes(f);
l = plot(ax, 1:10);
isempty(gco())
f.CurrentObject = l;
isequal(gco(), l)
```


## 🔗 Voir aussi

[gcf](../../../graphics/2_graphics_objects/1_object_management/gcf.md), [gca](../../../graphics/2_graphics_objects/1_object_management/gca.md), [gcbo](../../../graphics/2_graphics_objects/1_object_management/gcbo.md), [propriétés de figure](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.figure.properties.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
