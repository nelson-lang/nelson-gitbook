#import "nelson_help.typ": *

= license <core:license>

Affiche les informations de licence.

== Syntaxe

- #raw("license");
- #raw("r = license");
- #raw("[r, txt] = license");
- #raw("tf = license('test', feature)");
- #raw("[tf, msg] = license('checkout', feature)");

== Argument de sortie

/ r: a string: minimal string description about license
/ txt: a string: complète license text.
/ tf: 1 si #strong[feature]; est Nelson ou un module chargé dans cette session, 0 sinon.

== Description

Affiche ou retourne les informations de licence associées à l'installation de Nelson.

 #strong[license('test', feature)]; indique si une fonctionnalité est disponible : #strong[feature]; vaut #strong['nelson']; ou le nom d'un module. #strong[\[tf, msg\] \= license('checkout', feature)]; fait de même et renvoie aussi un message si elle est absente.


== Exemple

``````matlab
license()
r = license()
[r,txt] = license()
``````


== Voir aussi

#nlink(<core:banner>)[banner];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
