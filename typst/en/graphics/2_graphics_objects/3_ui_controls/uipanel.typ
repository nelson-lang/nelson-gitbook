#import "../../nelson_help.typ": *

= uipanel <graphics:2_graphics_objects.3_ui_controls.uipanel>

Create panel container.

== Syntax

- #raw("h = uipanel()");
- #raw("h = uipanel(parent)");
- #raw("h = uipanel(..., propertyName, propertyValue)");

== Input argument

/ parent: parent container (uifigure, figure, uipanel, uitab, uibuttongroup, uigridlayout).
/ propertyName, propertyValue: name-value pairs.

== Output argument

/ h: container object.

== Description

#strong[p \= uipanel]; creates a panel container in a new figure (uifigure). A panel groups UI components; children are positioned relative to the panel. Main properties: #strong[Title];, #strong[TitlePosition]; ('lefttop', 'centertop', 'righttop'), #strong[BackgroundColor];, #strong[ForegroundColor];, #strong[BorderType]; ('line', 'none'), #strong[BorderWidth];, #strong[BorderColor];, #strong[Position];, #strong[Scrollable];, #strong[AutoResizeChildren];, #strong[SizeChangedFcn];.

 In a figure, a new panel fills its parent: #strong[Units]; is 'normalized' and #strong[Position]; is \[0 0 1 1\]. In a uifigure, #strong[Units]; is 'pixels' and #strong[Position]; is \[20 20 260 221\].

 #strong[SizeChangedFcn]; runs when the panel size changes, before the statement that resized it returns; in a uifigure it also runs when the panel moves. It runs once at creation when given to #strong[uipanel]; and never while #strong[AutoResizeChildren]; is 'on', the default in a uifigure ('off' in a figure). Nothing runs while the figure, the panel or a container holding the panel is invisible: the callback runs once when the figure is shown, and once when the panel, or the container that was hiding it, is shown if the panel was created or resized meanwhile.


== Examples

Captured UI component for the help image.

``````matlab
f = uifigure('Visible', 'off', 'Name', 'Panel', 'Position', [100 100 420 260]);
p = uipanel(f, 'Title', 'Settings', 'Position', [80 45 260 170]);
uicheckbox(p, 'Text', 'Enabled', 'Value', true, 'Position', [25 95 120 24]);
uibutton(p, 'Text', 'Apply', 'Position', [25 45 100 28]);
drawnow();
``````


#align(center)[#image("uipanel_example.svg")]
uipanel

``````matlab

f = uifigure();
p = uipanel(f, 'Title', 'Options', 'Position', [20 20 260 221]);
b = uibutton(p, 'Text', 'OK', 'Position', [20 20 100 22]);

``````


== See also

#nlink(<gui:uifigure>)[uifigure];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
