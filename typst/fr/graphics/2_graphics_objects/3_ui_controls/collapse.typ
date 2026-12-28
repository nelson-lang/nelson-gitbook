#import "../../nelson_help.typ": *

= collapse <graphics:2_graphics_objects.3_ui_controls.collapse>

Replie les nœuds d'un arbre.

== Syntaxe

- #raw("collapse(t)");
- #raw("collapse(t, 'all')");

== Argument d'entrée

/ t: un objet arbre (créé par uitree) ou un objet nœud d'arbre (créé par uitreenode).
/ 'all': replie aussi tous les nœuds descendants (insensible à la casse, peut être abrégé).

== Description

#strong[collapse(t)]; replie les nœuds de premier niveau de l'arbre #strong[t];. Lorsque #strong[t]; est un nœud, seul ce nœud est replié.

 #strong[collapse(t, 'all')]; replie #strong[t]; et tous les nœuds situés en dessous, à tous les niveaux.

 Sans 'all', les descendants gardent leur état : ils réapparaissent tels quels lorsque leur parent est déplié.

 L'appel à #strong[collapse]; n'exécute pas le callback #strong[NodeCollapsedFcn]; de l'arbre.

 Une première entrée qui n'est ni un arbre ni un nœud lève l'erreur #strong[Nelson:uicomponent:expectedTree];.


== Exemple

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


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.expand>)[expand];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitree>)[uitree];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitreenode>)[uitreenode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
