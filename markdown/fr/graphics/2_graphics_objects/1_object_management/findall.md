# findall

Trouve des objets graphiques, y compris les handles caches.

## 📝 Syntaxe

- h = findall()
- h = findall(prop, value)
- h = findall(objhandles, prop, value)
- h = findall(objhandles, 'flat', ...)
- h = findall(objhandles, '-depth', d, ...)

## 📥 Argument d'entrée

- objhandles - objet graphique ou tableau d'objets graphiques depuis lesquels chercher.
- prop - nom de propriété sous forme de vecteur de caractères ou chaîne scalaire.
- value - valeur de propriété à rechercher.
- d - profondeur de recherche, entière positive ou nulle, ou Inf.

## 📤 Argument de sortie

- h - tableau colonne des objets graphiques trouvés.

## 📄 Description


<b>findall</b> parcourt la hiérarchie graphique comme <b>findobj</b>, mais inclut les objets dont <b>HandleVisibility</b> vaut <b>'off'</b> ou <b>'callback'</b>. 

Quand la recherche démarre depuis <b>groot</b>, les figures cachées sont parcourues même si <b>ShowHiddenHandles</b> vaut <b>'off'</b>.

## 💡 Exemple



```matlab
close all
f = figure('Visible', 'off', 'HandleVisibility', 'off', 'Tag', 'hiddenFigure');
h = findall(groot(), 'Tag', 'hiddenFigure')
```


## 🔗 Voir aussi

[findobj](../../../graphics/2_graphics_objects/1_object_management/findobj.md), [allchild](../../../graphics/2_graphics_objects/1_object_management/allchild.md), [groot](../../../graphics/2_graphics_objects/1_object_management/groot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.17.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
