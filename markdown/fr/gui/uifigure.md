# uifigure

Crée une figure pour des interfaces utilisateur.

## 📝 Syntaxe

- f = uifigure()
- f = uifigure(Name, Value)

## 📥 Argument d'entrée

- Name, Value - Paires nom-valeur de propriétés de figure. uifigure applique MenuBar = 'none', ToolBar = 'none', NumberTitle = 'off', Resize = 'on', WindowStyle = 'normal' et une taille par défaut de 560 par 420 pixels avant les propriétés fournies.

## 📤 Argument de sortie

- f - Handle graphique de figure.

## 📄 Description


uifigure crée une figure graphique configurée pour les boîtes de dialogue et contrôles d'interface. Le handle retourne peut être utilisé avec get, set, close, delete et comme parent des fonctions de dialogue UI. 

Les propriétés prises en charge sont les propriétés de figure disponibles dans Nelson, dont 'Name', 'Position', 'Visible', 'WindowStyle', 'Resize', 'Color', 'Tag' et les propriétés de callback.

## 💡 Exemples

Capture de figure UI pour l'image d'aide.

```matlab
f = uifigure('Visible', 'off', 'Name', 'Results', 'Position', [100 100 420 260]);
uilabel(f, 'Text', 'Result:', 'Position', [80 150 90 24]);
uibutton(f, 'Text', 'Run', 'Position', [80 95 100 30]);
uislider(f, 'Position', [210 110 150 3], 'Value', 55);
drawnow();
```
<img src="uifigure_example.svg" align="middle"/>
Créer une figure UI modale nommée.

```matlab
f = uifigure('Name', 'Results', 'WindowStyle', 'modal');
f.Name
close(f)
```


## 🔗 Voir aussi

[dialog](../gui/dialog.md), [uialert](../gui/uialert.md), [uiconfirm](../gui/uiconfirm.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | Introduction de la figure UI. |

<!--
## 👤 Auteur

Allan CORNET
-->
