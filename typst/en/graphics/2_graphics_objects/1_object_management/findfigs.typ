#import "../../nelson_help.typ": *

= findfigs <graphics:2_graphics_objects.1_object_management.findfigs>

Find visible figures placed off screen.

== Syntax

- #raw("h = findfigs()");

== Output argument

/ h: a column vector of figure objects, empty (0-by-1) when there is none.

== Description

#strong[h \= findfigs()]; returns the figures that are visible but cannot be seen because they lie completely outside the screen.

 A figure is reported when its #strong[Visible]; property is 'on' and its #strong[Position]; rectangle does not overlap the #strong[ScreenSize]; rectangle of the root object. Hidden figures are never reported.

 #strong[findfigs]; only reports the figures: it does not move them. Set their #strong[Position]; property to bring them back on screen.


== Example

``````matlab
f = figure('Visible', 'off', 'Position', [-2000 -2000 300 200]);
isempty(findfigs())
f.Visible = 'on';
h = findfigs();
any(h == f)
f.Position = [100 100 300 200];
isempty(findfigs())
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.1_object_management.groot>)[groot];, #nlink(<graphics:2_graphics_objects.1_object_management.findall>)[findall];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
