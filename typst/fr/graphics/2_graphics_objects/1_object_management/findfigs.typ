#import "../../nelson_help.typ": *

= findfigs <graphics:2_graphics_objects.1_object_management.findfigs>

Trouve les figures visibles placées hors de l'écran.

== Syntaxe

- #raw("h = findfigs()");

== Argument de sortie

/ h: un vecteur colonne d'objets figure, vide (0 x 1) s'il n'y en a aucune.

== Description

#strong[h \= findfigs()]; retourne les figures qui sont visibles mais que l'on ne peut pas voir, car elles se trouvent entièrement en dehors de l'écran.

 Une figure est retenue lorsque sa propriété #strong[Visible]; vaut 'on' et que le rectangle de sa propriété #strong[Position]; ne recouvre pas le rectangle #strong[ScreenSize]; de l'objet racine. Les figures masquées ne sont jamais retenues.

 #strong[findfigs]; se contente de signaler ces figures : elle ne les déplace pas. Modifiez leur propriété #strong[Position]; pour les ramener à l'écran.


== Exemple

``````matlab
f = figure('Visible', 'off', 'Position', [-2000 -2000 300 200]);
isempty(findfigs())
f.Visible = 'on';
h = findfigs();
any(h == f)
f.Position = [100 100 300 200];
isempty(findfigs())
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.1_object_management.groot>)[groot];, #nlink(<graphics:2_graphics_objects.1_object_management.findall>)[findall];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
