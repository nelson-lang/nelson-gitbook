# gcbf

Figure contenant l'objet dont le callback est en cours d'exécution.

## 📝 Syntaxe

- fig = gcbf()

## 📤 Argument de sortie

- fig - un objet graphique : une figure, ou [] si aucun callback n'est en cours.

## 📄 Description


<b>fig = gcbf()</b> retourne la figure qui contient l'objet dont le callback est en cours d'exécution. C'est la même valeur que la seconde sortie de <b>gcbo</b>. 

Si l'objet du callback est lui-même une figure, cette figure est retournée. S'il n'appartient à aucune figure, la figure courante est retournée (une figure est créée s'il n'en existe aucune). 

En dehors d'un callback, ou si l'objet du callback n'existe plus, <b>gcbf</b> retourne une matrice vide ([]). 

Contrairement à <b>gcf</b>, le résultat ne dépend pas de la figure courante : un callback retrouve sa propre figure même si une autre figure est devenue courante entre-temps.

## 💡 Exemples

Le callback lit le nom de sa figure.

```matlab
f = figure('Visible', 'off', 'Name', 'Settings');
b = uicontrol(f, 'Style', 'pushbutton', 'CreateFcn', 'disp(gcbf().Name)');
isempty(gcbf())
```
Un bouton qui ferme sa propre figure (cliquez sur le bouton).

```matlab
f = figure('Name', 'Dialog');
uicontrol(f, 'Style', 'pushbutton', 'String', 'Close', 'Callback', 'close(gcbf())');
```


## 🔗 Voir aussi

[gcbo](../../../graphics/2_graphics_objects/1_object_management/gcbo.md), [gcf](../../../graphics/2_graphics_objects/1_object_management/gcf.md), [uicontrol](../../../graphics/2_graphics_objects/3_ui_controls/uicontrol.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
