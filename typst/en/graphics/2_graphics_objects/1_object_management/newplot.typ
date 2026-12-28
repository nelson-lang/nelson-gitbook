#import "../../nelson_help.typ": *

= newplot <graphics:2_graphics_objects.1_object_management.newplot>

Prepare to produce a new plot.

== Syntax

- #raw("go = newplot()");
- #raw("go = newplot(ax)");

== Input argument

/ ax: specified figure or axes rather than the current figure and axes.

== Output argument

/ go: a graphics object: axes type.

== Description

#strong[newplot]; prepares a figure and axes for graphics commands.

 The #strong[NextPlot]; property of the axes selects what is prepared:

 'add' keeps the axes and its children as they are.

 'replacechildren' deletes the children of the axes and keeps its properties.

 'replace' deletes the children of the axes and resets all its properties, except Position and Units, to their default values. On an axes with two y rulers, only the active side is cleared.

 'replaceall' deletes the children of the axes and resets all its properties, except Position and Units, on both sides of an axes with two y rulers.

 Plotting functions such as plot, bar or surf call #strong[newplot];: a property set on the axes before the plot (a font size, a grid, a tag) is reset by the plot unless NextPlot is 'add' or 'replacechildren'. Set it after the plot.

 A plot on an axes whose NextPlot is 'replace' also turns its Box on. With 'replacechildren' or 'add', Box is left as it is.

 To keep an axes style across plots, set defaults on the figure, on a panel or on the root, with names of the form Default#emph[Type];#emph[Property]; (for example 'DefaultAxesColor'): a new or reset axes takes the default of its nearest container, then the one of the root. A default color is kept when the theme of the figure changes. The value 'remove' deletes a default.


== Examples

``````matlab
h = newplot()
``````

A dark axes style that survives the plot

``````matlab
bg = [0.08 0.09 0.11];
f = figure('Color', bg);
set(f, 'DefaultAxesColor', bg, 'DefaultAxesXColor', [0.6 0.6 0.6], 'DefaultAxesYColor', [0.6 0.6 0.6]);
ax = axes('Parent', f);
plot(ax, 1:10, rand(1, 10));
get(ax, {'Color', 'XColor', 'YColor'})
``````


== See also

#nlink(<graphics:1_plots.1_line_plots.plot>)[plot];, #nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
