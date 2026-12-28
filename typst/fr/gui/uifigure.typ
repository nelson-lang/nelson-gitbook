#import "nelson_help.typ": *

= uifigure <gui:uifigure>

Crée une figure pour des interfaces utilisateur.

== Syntaxe

- #raw("f = uifigure()");
- #raw("f = uifigure(Name, Value)");

== Argument d'entrée

/ Name, Value: Paires nom-valeur de propriétés de figure. uifigure applique MenuBar \= 'none', ToolBar \= 'none', NumberTitle \= 'off', Resize \= 'on', WindowStyle \= 'normal' et une taille par défaut de 560 par 420 pixels avant les propriétés fournies.

== Argument de sortie

/ f: Handle graphique de figure.

== Description

uifigure crée une figure graphique configurée pour les boîtes de dialogue et contrôles d'interface. Le handle retourne peut être utilisé avec get, set, close, delete et comme parent des fonctions de dialogue UI.

 Les propriétés prises en charge sont les propriétés de figure disponibles dans Nelson, dont 'Name', 'Position', 'Visible', 'WindowStyle', 'Resize', 'Color', 'Tag' et les propriétés de callback.


== Exemples

Capture de figure UI pour l'image d'aide.

``````matlab
f = uifigure('Visible', 'off', 'Name', 'Results', 'Position', [100 100 420 260]);
uilabel(f, 'Text', 'Result:', 'Position', [80 150 90 24]);
uibutton(f, 'Text', 'Run', 'Position', [80 95 100 30]);
uislider(f, 'Position', [210 110 150 3], 'Value', 55);
drawnow();
``````


#align(center)[#image("uifigure_example.svg")]
Créer une figure UI modale nommée.

``````matlab
f = uifigure('Name', 'Results', 'WindowStyle', 'modal');
f.Name
close(f)
``````


== Voir aussi

#nlink(<gui:dialog>)[dialog];, #nlink(<gui:uialert>)[uialert];, #nlink(<gui:uiconfirm>)[uiconfirm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [Introduction de la figure UI.],
)

// Auteur: Allan CORNET
