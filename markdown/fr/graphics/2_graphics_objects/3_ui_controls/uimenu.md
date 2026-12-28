# uimenu

Créer un objet graphique menu ou entrée de menu.

## 📝 Syntaxe

- m = uimenu()
- m = uimenu(parent)
- m = uimenu(propertyName, propertyValue, ...)
- m = uimenu(parent, propertyName, propertyValue, ...)

## 📥 Argument d'entrée

- parent - Objet graphique figure, menu contextuel ou menu. Si cet argument est omis, la figure courante est utilisée.
- propertyName - Nom de propriété : chaîne scalaire ou vecteur ligne de caractères.
- propertyValue - Valeur compatible avec le nom de propriété.

## 📤 Argument de sortie

- m - Objet graphique menu.

## 📄 Description


<b>uimenu</b> crée un menu dans la barre de menus d'une figure, un sous-menu ou une entrée de menu contextuel selon le parent. 

La propriété <b>Text</b> contrôle le libellé affiché. Les caractères esperluette sont conservés afin que la boîte a outils native expose les mnémoniques clavier. 

La propriété <b>Position</b> ordonne les menus freres. La propriété <b>Children</b> liste les enfants dans la hiérarchie graphique. 

Voir [proprietes de uimenu](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.uimenu.properties.md) pour la liste complète des propriétés.

## 💡 Exemple

Créer un menu de figure.

```matlab

f = figure();
fileMenu = uimenu(f, 'Text', '&File');
uimenu(fileMenu, 'Text', 'Open', 'Accelerator', 'O');
uimenu(fileMenu, 'Text', 'Checked item', 'Checked', 'on', 'Separator', 'on');

```


## 🔗 Voir aussi

[proprietes de uimenu](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.uimenu.properties.md).