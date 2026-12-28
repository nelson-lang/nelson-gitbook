#import "nelson_help.typ": *

= getpref <preferences:getpref>

Lit la valeur de préférences persistantes.

== Syntaxe

- #raw("s = getpref()");
- #raw("g = getpref(group)");
- #raw("value = getpref(group, pref)");
- #raw("value = getpref(group, pref, default)");
- #raw("values = getpref(group, {pref1, ..., prefN})");
- #raw("values = getpref(group, {pref1, ..., prefN}, {default1, ..., defaultN})");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.
/ default: n'importe quelle valeur utilisée lorsque la préférence n'existe pas. Avec plusieurs noms, un tableau de cellules contenant une valeur par défaut par nom.

== Argument de sortie

/ s: une structure avec un champ par groupe. Chaque champ est une structure avec un champ par préférence de ce groupe.
/ g: une structure avec un champ par préférence du groupe #strong[group];, ou un double vide \[\] si le groupe n'existe pas.
/ value: la valeur de la préférence.
/ values: un tableau de cellules de même taille que pref, contenant la valeur de chaque préférence.

== Description

#strong[s \= getpref()]; retourne toutes les préférences enregistrées, rangées par groupe. Elle retourne une structure sans champ lorsqu'aucune préférence n'est enregistrée.

 #strong[g \= getpref(group)]; retourne toutes les préférences du groupe #strong[group]; dans une structure, avec un champ par préférence. Elle retourne un double vide \[\] (sans erreur) si le groupe n'existe pas.

 #strong[value \= getpref(group, pref)]; retourne la valeur de la préférence #strong[pref]; du groupe #strong[group];. Une erreur est levée si le groupe ou la préférence n'existe pas. Lorsque #strong[pref]; contient plusieurs noms, les valeurs sont retournées dans un tableau de cellules de même taille que #strong[pref];.

 #strong[value \= getpref(group, pref, default)]; retourne la valeur enregistrée si la préférence existe. Sinon, la préférence est créée avec #strong[default]; comme valeur (le groupe est aussi créé si besoin) et #strong[default]; est retourné. Avec plusieurs noms, #strong[default]; doit être un tableau de cellules contenant une valeur par nom, et seules les préférences manquantes sont créées.

 Les préférences sont lues dans le fichier #strong[preferences.nh5]; du répertoire des préférences (voir #strong[prefdir];).


== Exemple

Lit des préférences, avec et sans valeur par défaut, puis supprime le groupe.

``````matlab
setpref('myToolboxDemo', 'theme', 'dark');
theme = getpref('myToolboxDemo', 'theme')
fontSize = getpref('myToolboxDemo', 'fontSize', 12)
ispref('myToolboxDemo', 'fontSize')
values = getpref('myToolboxDemo', {'theme', 'fontSize', 'margin'}, {'light', 10, 5})
g = getpref('myToolboxDemo')
s = getpref();
s.myToolboxDemo
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:rmpref>)[rmpref];, #nlink(<core:prefdir>)[prefdir];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
