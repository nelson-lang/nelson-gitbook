#import "../../nelson_help.typ": *

= gco <graphics:2_graphics_objects.1_object_management.gco>

Current object of the current figure.

== Syntax

- #raw("h = gco()");

== Output argument

/ h: a graphics object: the current object, or \[\] when there is none.

== Description

#strong[h \= gco()]; returns the #strong[CurrentObject]; property of the current figure, that is the last object the user clicked in that figure.

 Creating an object does not make it the current object. The property can also be set directly, for example #strong[f.CurrentObject \= h];.

 #strong[gco]; never creates a figure. It returns an empty matrix (\[\]) when no figure exists, when the current figure has no current object, when that object has been deleted, or when its #strong[HandleVisibility]; property is not 'on'.


== Example

``````matlab
f = figure('Visible', 'off');
ax = axes(f);
l = plot(ax, 1:10);
isempty(gco())
f.CurrentObject = l;
isequal(gco(), l)
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:2_graphics_objects.1_object_management.gca>)[gca];, #nlink(<graphics:2_graphics_objects.1_object_management.gcbo>)[gcbo];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.figure.properties>)[figure properties];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
