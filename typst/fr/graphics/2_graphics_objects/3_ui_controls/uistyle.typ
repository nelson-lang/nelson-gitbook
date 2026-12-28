#import "../../nelson_help.typ": *

= uistyle <graphics:2_graphics_objects.3_ui_controls.uistyle>

Crée un style pour les cellules d'une table.

== Syntaxe

- #raw("s = uistyle()");
- #raw("s = uistyle(propertyName, propertyValue, ...)");

== Argument d'entrée

/ propertyName, propertyValue: paires nom-valeur qui fixent les propriétés du style (noms insensibles à la casse), ou une structure scalaire avec ces champs.

== Argument de sortie

/ s: un objet uistyle.

== Description

#strong[s \= uistyle(...)]; crée un style que #strong[addStyle]; applique à des cellules, des lignes, des colonnes ou à toute une #strong[uitable];. Une propriété vide laisse en place la valeur de la table.

 Propriétés :

 

- #strong[BackgroundColor]; : couleur de la cellule, en triplet RGB, en code hexadécimal comme '\#FF8800', en nom de couleur comme 'red' ou 'r', ou #strong[\[\]];. Elle est stockée en triplet RGB de doubles.
- #strong[FontColor]; : couleur du texte, sous les mêmes formes que #strong[BackgroundColor];.
- #strong[FontWeight]; : 'normal', 'bold' ou ''.
- #strong[FontAngle]; : 'normal', 'italic' ou ''.
- #strong[FontName]; : un nom de police ou ''.
- #strong[HorizontalAlignment]; : 'left', 'center', 'right' ou ''.
- #strong[HorizontalClipping]; ('left', 'right' ou ''), #strong[Icon];, #strong[IconAlignment]; ('left', 'center', 'right', 'leftmargin', 'rightmargin' ou '') et #strong[Interpreter]; ('none', 'html', 'latex', 'tex' ou '') : vérifiées et stockées, pas encore dessinées. Les valeurs texte sont stockées en vecteurs de caractères minuscules. Un uistyle est une valeur : le modifier après #strong[addStyle]; ne change pas la table.

 L'affichage d'un style liste les propriétés renseignées, ou toutes les propriétés quand aucune ne l'est.


== Exemple

Les jours de moins de 4 heures d'utilisation en orange.

``````matlab
f = figure('Position', [100 100 360 180]);
hours = [6.5; 3.2; 7.1; 2.8; 5.0];
t = uitable(f, 'Data', [(1:5)', hours], 'ColumnName', {'Day', 'Hours'}, 'Position', [10 10 340 160]);
s = uistyle('BackgroundColor', [1 0.65 0], 'FontWeight', 'bold')
addStyle(t, s, 'row', find(hours < 4));
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.removeStyle>)[removeStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitable>)[uitable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
