#import "nelson_help.typ": *

= rmpref <preferences:rmpref>

Supprime un groupe de préférences ou des préférences.

== Syntaxe

- #raw("rmpref(group)");
- #raw("rmpref(group, pref)");
- #raw("rmpref(group, {pref1, ..., prefN})");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.

== Description

#strong[rmpref(group)]; supprime le groupe et toutes ses préférences.

 #strong[rmpref(group, pref)]; supprime seulement les préférences indiquées. Le groupe lui-même est conservé, même s'il devient vide.

 Une erreur est levée si le groupe n'existe pas, ou si l'une des préférences n'existe pas. Dans ce cas, rien n'est supprimé. La modification est écrite immédiatement dans le fichier #strong[preferences.nh5]; du répertoire des préférences (voir #strong[prefdir];).


== Exemple

Supprime quelques préférences, puis le groupe entier.

``````matlab
setpref('myToolboxDemo', {'a', 'b', 'c'}, {1, 2, 3});
rmpref('myToolboxDemo', {'a', 'b'});
ispref('myToolboxDemo', {'a', 'b', 'c'})
rmpref('myToolboxDemo');
ispref('myToolboxDemo')
``````


== Voir aussi

#nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:getpref>)[getpref];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
