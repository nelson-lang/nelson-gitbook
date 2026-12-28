#import "../../nelson_help.typ": *

= expand <graphics:2_graphics_objects.3_ui_controls.expand>

Déplie les nœuds d'un arbre.

== Syntaxe

- #raw("expand(t)");
- #raw("expand(t, 'all')");

== Argument d'entrée

/ t: un objet arbre (créé par uitree) ou un objet nœud d'arbre (créé par uitreenode).
/ 'all': déplie aussi tous les nœuds descendants (insensible à la casse, peut être abrégé).

== Description

#strong[expand(t)]; déplie les nœuds de premier niveau de l'arbre #strong[t];. Lorsque #strong[t]; est un nœud, seul ce nœud est déplié.

 #strong[expand(t, 'all')]; déplie #strong[t]; et tous les nœuds situés en dessous, à tous les niveaux.

 Les nœuds sont repliés à leur création. Déplier un nœud ne change pas l'état de ses descendants : un enfant replié auparavant reste replié.

 L'appel à #strong[expand]; n'exécute pas le callback #strong[NodeExpandedFcn]; de l'arbre.

 Une première entrée qui n'est ni un arbre ni un nœud lève l'erreur #strong[Nelson:uicomponent:expectedTree];.


== Exemple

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


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.collapse>)[collapse];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitree>)[uitree];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitreenode>)[uitreenode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
