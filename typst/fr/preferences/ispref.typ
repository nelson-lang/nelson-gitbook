#import "nelson_help.typ": *

= ispref <preferences:ispref>

Teste l'existence d'un groupe de préférences ou de préférences.

== Syntaxe

- #raw("tf = ispref(group)");
- #raw("tf = ispref(group, pref)");
- #raw("tf = ispref(group, {pref1, ..., prefN})");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.

== Argument de sortie

/ tf: un scalaire logique, ou un tableau logique de même taille que pref lorsque plusieurs noms sont donnés.

== Description

#strong[tf \= ispref(group)]; retourne #strong[true]; si le groupe de préférences existe, et #strong[false]; sinon.

 #strong[tf \= ispref(group, pref)]; retourne #strong[true]; si la préférence existe dans le groupe. Avec plusieurs noms, le résultat est un tableau logique avec un élément par nom. Un groupe absent donné #strong[false]; pour chaque nom, sans lever d'erreur.

 Une erreur est levée si un nom de groupe ou de préférence n'est pas un nom de variable valide.


== Exemple

Teste un groupe et plusieurs préférences, puis supprime le groupe.

``````matlab
ispref('myToolboxDemo')
setpref('myToolboxDemo', 'precision', 4);
ispref('myToolboxDemo')
ispref('myToolboxDemo', {'precision', 'units'})
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:rmpref>)[rmpref];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
