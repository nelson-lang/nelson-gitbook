# uicontextmenu

Créer un objet graphique de menu contextuel.

## 📝 Syntaxe

- cm = uicontextmenu()
- cm = uicontextmenu(parent)
- cm = uicontextmenu(propertyName, propertyValue, ...)
- cm = uicontextmenu(parent, propertyName, propertyValue, ...)

## 📥 Argument d'entrée

- parent - Objet graphique figure. Si cet argument est omis, la figure courante est utilisée.
- propertyName - Nom de propriété : chaîne scalaire ou vecteur ligne de caractères.
- propertyValue - Valeur compatible avec le nom de propriété.

## 📤 Argument de sortie

- cm - Objet graphique de menu contextuel.

## 📄 Description


<b>uicontextmenu</b> crée un menu contextuel qui peut être assigné à la propriété <b>ContextMenu</b> des figures, axes, contrôles et autres objets graphiques. 

Les entrées de menu sont créées avec <b>uimenu</b> en utilisant le menu contextuel comme parent. 

Voir [proprietes de uicontextmenu](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.uicontextmenu.properties.md) pour la liste complète des propriétés.

## 💡 Exemple

Associer un menu contextuel a des axes.

```matlab

f = figure();
ax = axes('Parent', f);
cm = uicontextmenu(f);
uimenu(cm, 'Text', 'Reset view', 'MenuSelectedFcn', 'disp(''reset'')');
ax.ContextMenu = cm;

```


## 🔗 Voir aussi

[proprietes de uicontextmenu](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.uicontextmenu.properties.md).