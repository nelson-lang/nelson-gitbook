#import "../../nelson_help.typ": *

= theme <graphics:3_labels_styling.2_color_styling.theme>

Définit le thème de couleur d'une figure.

== Syntaxe

- #raw("theme(themename)");
- #raw("theme(f, themename)");
- #raw("theme(f, t)");
- #raw("t = theme(...)");

== Argument d'entrée

/ themename: une chaîne : 'light' ou 'dark'.
/ f: un objet graphique. Figure cible. Si un objet non figure est fourni, sa figure ancêtre est utilisée. Si omis, la figure courante est utilisée.
/ t: un objet thème, tel que renvoyé par la propriété #strong[Theme]; d'une figure.

== Argument de sortie

/ t: l'objet thème applique à la figure.

== Description

#strong[theme]; définit le thème de couleur d'une figure a #strong['light']; ou #strong['dark'];.

 L'application d'un thème met à jour la propriété #strong[Theme]; de la figure ainsi que les couleurs de la figure et de ses enfants qui utilisent des couleurs gérées par le thème.

 Sans argument figure, le thème est appliqué à la figure courante renvoyée par #strong[gcf];.

 Les composants d'interface suivent aussi le theme, y compris dans les panneaux, groupes de boutons et onglets : #strong[BackgroundColor];, #strong[ForegroundColor]; et #strong[FontColor]; des uicontrol, uipanel, uibuttongroup, uitab et uitable. Avec le theme sombre, boutons, textes et conteneurs prennent un fond gris fonce, les champs de saisie, menus deroulants, listes et cellules de tableau un fond presque noir, et le texte un gris clair. Le fond d'un uicontrol suit son #strong[Style];.

 Une couleur choisie par l'utilisateur, a la creation ou plus tard, est conservee au changement de theme, meme si elle vaut la valeur par defaut. Les bordures des panneaux ne changent pas.

 La barre d'onglets d'un uitabgroup et les en-tetes de colonnes et de lignes d'un uitable sont dessines avec les couleurs du theme. Le titre d'un onglet prend la #strong[ForegroundColor]; de son onglet ; la #strong[BackgroundColor]; d'un onglet colore sa page et son bouton lorsqu'il est selectionne. La zone d'un uitable sous la derniere ligne prend la premiere couleur de #strong[BackgroundColor];.


== Exemples

Appliquer un thème sombre a une figure.

``````matlab
f = figure();
surf(peaks);
theme(f, 'dark');

``````

Interroger le thème applique à la figure courante.

``````matlab
f = figure();
t = theme('light')

``````

Les composants d'interface suivent le theme sombre ; une couleur choisie par l'utilisateur est conservee.

``````matlab
f = figure('Theme', 'dark');
tg = uitabgroup(f, 'Position', [0 0.5 1 0.5]);
t1 = uitab(tg, 'Title', 'Data');
t2 = uitab(tg, 'Title', 'Notes', 'ForegroundColor', [1 1 0]);
tb = uitable(t1, 'Data', magic(3));
p = uipanel(f, 'Position', [0 0 1 0.5]);
b = uicontrol(p, 'Style', 'pushbutton', 'String', 'Go', 'Position', [10 10 60 25]);
m = uicontrol(p, 'Style', 'popupmenu', 'String', {'a', 'b'}, 'Position', [80 10 60 25]);
b.BackgroundColor
m.BackgroundColor
tb.BackgroundColor
t2.ForegroundColor

``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:3_labels_styling.2_color_styling.colororder>)[colororder];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
