# gcbo

Objet graphique dont le callback est en cours d'exécution.

## 📝 Syntaxe

- h = gcbo()
- [h, fig] = gcbo()

## 📤 Argument de sortie

- h - un objet graphique : l'objet dont le callback s'exécute, ou [] si aucun callback n'est en cours.
- fig - un objet graphique : la figure qui contient h, ou [] si aucun callback n'est en cours.

## 📄 Description


<b>h = gcbo()</b> retourne l'objet graphique propriétaire du callback en cours d'exécution, par exemple le bouton dont le <b>Callback</b> ou la <b>CreateFcn</b> s'exécute. 

Lorsque des callbacks sont imbriqués, c'est l'objet du plus interne qui est retourné. 

En dehors d'un callback, ou si l'objet a été supprimé entre-temps, <b>h</b> et <b>fig</b> sont tous deux vides ([]). 

<b>[h, fig] = gcbo()</b> retourne aussi la figure qui contient l'objet. Si l'objet est lui-même une figure, <b>fig</b> est cette figure. Si l'objet n'appartient à aucune figure, <b>fig</b> est la figure courante (une figure est créée s'il n'en existe aucune). 

Cette fonction est utile lorsqu'une même fonction de callback est partagée par plusieurs objets et doit savoir lequel l'a déclenchée.

## 💡 Exemples

Le callback lit l'objet qui l'a appelé.

```matlab
f = figure('Visible', 'off');
b = uicontrol(f, 'Style', 'pushbutton', 'String', 'OK', ...
  'CreateFcn', 'disp(gcbo().Style)');
isempty(gcbo())
```
Un même callback partagé par deux boutons (cliquez sur un bouton).

```matlab
f = figure();
cb = 'disp(gcbo().String)';
uicontrol(f, 'Style', 'pushbutton', 'String', 'Left', 'Position', [20 20 80 30], 'Callback', cb);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Right', 'Position', [120 20 80 30], 'Callback', cb);
```


## 🔗 Voir aussi

[gcbf](../../../graphics/2_graphics_objects/1_object_management/gcbf.md), [gco](../../../graphics/2_graphics_objects/1_object_management/gco.md), [gcf](../../../graphics/2_graphics_objects/1_object_management/gcf.md), [uicontrol](../../../graphics/2_graphics_objects/3_ui_controls/uicontrol.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
