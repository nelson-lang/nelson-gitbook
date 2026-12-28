#import "../nelson_help.typ": *

= strip <string:7_edit_text.strip>

Supprimer des caractères en début et fin de texte.

== Syntaxe

- #raw("res = strip(str)");
- #raw("res = strip(str, side)");
- #raw("res = strip(str, side, stripCharacter)");

== Argument d'entrée

/ str: tableau de caractères, chaîne scalaire, tableau de chaînes ou cellule de vecteurs de caractères.
/ side: sélecteur de cote optionnel : leading, trailing, left, right ou both lorsque c'est pris en charge.
/ stripCharacter: caractère optionnel à supprimer à la place des blancs.

== Argument de sortie

/ res: texte dont les caractères sélectionnés en début ou fin ont été supprimés.

== Description

strip supprimé par défaut les blancs en début et fin de texte.

 Des arguments optionnels peuvent sélectionner un cote et le caractère à supprimer lorsque le module string le prend en charge.


== Fonction(s) utilisée(s)

strtrim

== Exemple

Supprimer les blancs au début et à la fin d'une chaîne.

``````matlab
txt = strip("  Nel Son  ")
``````


== Voir aussi

#nlink(<string:7_edit_text.strtrim>)[strtrim];, #nlink(<string:7_edit_text.deblank>)[deblank];, #nlink(<string:7_edit_text.lower>)[lower];, #nlink(<string:7_edit_text.upper>)[upper];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
