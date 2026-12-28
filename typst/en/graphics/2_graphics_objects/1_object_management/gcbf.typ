#import "../../nelson_help.typ": *

= gcbf <graphics:2_graphics_objects.1_object_management.gcbf>

Figure that contains the object whose callback is running.

== Syntax

- #raw("fig = gcbf()");

== Output argument

/ fig: a graphics object: a figure, or \[\] when no callback is running.

== Description

#strong[fig \= gcbf()]; returns the figure that holds the object whose callback is being executed. It is the same as the second output of #strong[gcbo];.

 When the object of the callback is itself a figure, that figure is returned. When it is not inside a figure, the current figure is returned (a figure is created if none exists).

 Outside a callback, or when the object of the callback no longer exists, #strong[gcbf]; returns an empty matrix (\[\]).

 Unlike #strong[gcf];, the result does not depend on which figure is current: a callback can safely find its own figure even if another figure was made current meanwhile.


== Examples

The callback reads the name of its figure.

``````matlab
f = figure('Visible', 'off', 'Name', 'Settings');
b = uicontrol(f, 'Style', 'pushbutton', 'CreateFcn', 'disp(gcbf().Name)');
isempty(gcbf())
``````

A button that closes its own figure (click the button).

``````matlab
f = figure('Name', 'Dialog');
uicontrol(f, 'Style', 'pushbutton', 'String', 'Close', 'Callback', 'close(gcbf())');
``````


== See also

#nlink(<graphics:2_graphics_objects.1_object_management.gcbo>)[gcbo];, #nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uicontrol>)[uicontrol];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
