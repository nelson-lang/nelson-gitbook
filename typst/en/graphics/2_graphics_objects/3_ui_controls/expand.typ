#import "../../nelson_help.typ": *

= expand <graphics:2_graphics_objects.3_ui_controls.expand>

Expand the nodes of a tree.

== Syntax

- #raw("expand(t)");
- #raw("expand(t, 'all')");

== Input argument

/ t: a tree object (created by uitree) or a tree node object (created by uitreenode).
/ 'all': also expands every descendant node (case-insensitive, may be abbreviated).

== Description

#strong[expand(t)]; expands the top-level nodes of the tree #strong[t];. When #strong[t]; is a tree node, only that node is expanded.

 #strong[expand(t, 'all')]; expands #strong[t]; and every node below it, at every level.

 Nodes are collapsed when they are created. Expanding a node does not change the state of its descendants: a child collapsed earlier stays collapsed.

 Calling #strong[expand]; does not run the #strong[NodeExpandedFcn]; callback of the tree.

 A first input that is not a tree or a tree node raises the error #strong[Nelson:uicomponent:expectedTree];.


== Example

``````matlab
f = uifigure();
t = uitree(f, 'Position', [20 20 200 200]);
n1 = uitreenode(t, 'Text', 'Fruits');
n11 = uitreenode(n1, 'Text', 'Apples');
uitreenode(n11, 'Text', 'Gala');
n2 = uitreenode(t, 'Text', 'Vegetables');
uitreenode(n2, 'Text', 'Carrot');
expand(t);
expand(n1, 'all');
``````


== See also

#nlink(<graphics:2_graphics_objects.3_ui_controls.collapse>)[collapse];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitree>)[uitree];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitreenode>)[uitreenode];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
