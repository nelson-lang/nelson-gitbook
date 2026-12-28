#import "../../nelson_help.typ": *

= collapse <graphics:2_graphics_objects.3_ui_controls.collapse>

Collapse the nodes of a tree.

== Syntax

- #raw("collapse(t)");
- #raw("collapse(t, 'all')");

== Input argument

/ t: a tree object (created by uitree) or a tree node object (created by uitreenode).
/ 'all': also collapses every descendant node (case-insensitive, may be abbreviated).

== Description

#strong[collapse(t)]; collapses the top-level nodes of the tree #strong[t];. When #strong[t]; is a tree node, only that node is collapsed.

 #strong[collapse(t, 'all')]; collapses #strong[t]; and every node below it, at every level.

 Without 'all', the descendants keep their state: they are shown again as they were when their parent is expanded.

 Calling #strong[collapse]; does not run the #strong[NodeCollapsedFcn]; callback of the tree.

 A first input that is not a tree or a tree node raises the error #strong[Nelson:uicomponent:expectedTree];.


== Example

``````matlab
f = uifigure();
t = uitree(f, 'Position', [20 20 200 200]);
n1 = uitreenode(t, 'Text', 'Fruits');
n11 = uitreenode(n1, 'Text', 'Apples');
uitreenode(n11, 'Text', 'Gala');
uitreenode(n1, 'Text', 'Banana');
expand(t, 'all');
collapse(n11);
collapse(t, 'all');
``````


== See also

#nlink(<graphics:2_graphics_objects.3_ui_controls.expand>)[expand];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitree>)[uitree];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitreenode>)[uitreenode];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
