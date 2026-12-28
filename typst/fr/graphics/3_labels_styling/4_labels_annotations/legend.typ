#import "../../nelson_help.typ": *

= legend <graphics:3_labels_styling.4_labels_annotations.legend>

Ajoute une légende aux axes.

== Syntaxe

- #raw("legend()");
- #raw("legend(label1, ..., labelN)");
- #raw("legend(labels)");
- #raw("legend(plotHandles, labels)");
- #raw("legend('off')");
- #raw("legend('hide')");
- #raw("legend('show')");
- #raw("legend('toggle')");
- #raw("legend('boxon')");
- #raw("legend('boxoff')");
- #raw("legend(ax, ...)");
- #raw("legend(ax, plotHandles, labels)");
- #raw("legend(..., 'Location', lcn)");
- #raw("legend(..., propertyName, propertyValue)");
- #raw("L = legend(...)");
- #raw("[L, icons, plots, text] = legend(...)");

== Argument d'entrée

/ label1, ..., labelN: définit les étiquettes de la légende.
/ labels: cellule de vecteurs de caractères ou tableau de chaînes.
/ plotHandles: objets graphiques a inclure dans la légende.
/ 'off': supprime la légende.
/ 'toggle': active ou désactive la visibilité de la légende.
/ 'hide': masque la légende.
/ 'show': affiche la légende.
/ 'boxon': affiche l'encadre autour de la légende.
/ 'boxoff': masque l'encadre autour de la légende.
/ ax: axes ou axes polaires cible.
/ lcn: emplacement de la légende. La valeur par défaut est 'northeast'.
/ propertyName: chaîne scalaire ou vecteur ligne de caractères.
/ propertyValue: une valeur.

== Argument de sortie

/ L: un objet graphique de type legend.
/ icons: vecteur d'objets graphiques réserve aux icônes de légende.
/ plots: objets graphiques représentés par la légende.
/ text: vecteur d'objets graphiques réserve aux textes de légende.

== Description

#strong[legend]; crée ou met à jour une légende attachée aux axes cibles.

 Si les étiquettes sont omises, elles sont prises depuis la propriété #strong[DisplayName]; des objets traces. Quand #strong[AutoUpdate]; vaut #strong[on];, les nouveaux objets traces sont ajoutés automatiquement.

 L'objet renvoye a le type #strong[legend]; et prend en charge les propriétés #strong[AutoUpdate];, #strong[Box];, #strong[BackgroundAlpha];, #strong[Color];, #strong[EdgeColor];, #strong[FontName];, #strong[FontSize];, #strong[FontAngle];, #strong[FontWeight];, #strong[Interpréter];, #strong[ItemHitFcn];, #strong[LineWidth];, #strong[Location];, #strong[NumColumns];, #strong[Orientation];, #strong[IconColumnWidth];, #strong[Direction];, #strong[Position];, #strong[String];, #strong[TextColor];, #strong[Units];, #strong[Title];, ainsi que les propriétés communes des objets graphiques.

 #strong[Emplacement de la légende sur le graphique :];

 'northeast' ou 'NE' : en haut à droite (par défaut).

 'north' ou 'N' : en haut au centre.

 'south' ou 'S' : en bas au centre.

 'east' ou 'E' : au milieu à droite.

 'west' ou 'W' : au milieu à gauche.

 'northwest' ou 'NW' : en haut à gauche.

 'southeast' ou 'SE' : en bas à droite.

 'southwest' ou 'SW' : en bas à gauche.

 Les emplacements extérieurs sont aussi pris en charge : 'northoutside', 'southoutside', 'eastoutside', 'westoutside', 'northeastoutside', 'northwestoutside', 'southeastoutside', 'southwestoutside' et 'bestoutside'.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.legend.properties>)[proprietes de legend]; pour la liste complète des propriétés.


== Exemples

``````matlab
f = figure();
x = linspace(0, 10);
y1 = sin(x);
y2 = cos(x);
ax = gca();
plot(ax, x, y1, 'DisplayName', 'sin(x)');
hold(ax, 'on');
plot(ax, x, y2, 'DisplayName', 'cos(x)');
legend(ax, 'Location', 'N')
``````


#align(center)[#image("legend.svg")]
``````matlab
f = figure();
x = 1:5;
plot(x, x);
hold on
plot(x, x .^ 2);
lgd = legend({'linear'; 'quadratic'}, 'NumColumns', 2);
title(lgd, 'Curves')
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.legend.properties>)[proprietes de legend];, #nlink(<graphics:3_labels_styling.4_labels_annotations.title>)[title];, #nlink(<graphics:3_labels_styling.4_labels_annotations.text>)[text];, #nlink(<graphics:1_plots.1_line_plots.plot>)[plot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
