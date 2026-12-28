#import "nelson_help.typ": *

= setpref <preferences:setpref>

Définit la valeur de préférences persistantes.

== Syntaxe

- #raw("setpref(group, pref, value)");
- #raw("setpref(group, {pref1, ..., prefN}, {value1, ..., valueN})");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.
/ value: n'importe quelle valeur lorsque pref est un seul nom, ou un tableau de cellules contenant une valeur par nom lorsque pref contient plusieurs noms.

== Description

#strong[setpref(group, pref, value)]; enregistre #strong[value]; dans la préférence #strong[pref]; de #strong[group];. Le groupe et la préférence sont créés s'ils n'existent pas, et une valeur existante est remplacée.

 La valeur peut être de tout type que Nelson sait sauvegarder (numérique, logique, texte, cellule, structure, ...). Elle est écrite immédiatement dans le fichier #strong[preferences.nh5]; du répertoire des préférences (voir #strong[prefdir];) et est donc conservée pour la session Nelson suivante.

 Lorsque plusieurs noms sont donnés, #strong[value]; doit être un tableau de cellules ayant le même nombre d'éléments, sinon une erreur est levée.


== Exemple

Enregistre, remplace et lit des préférences, puis supprime le groupe.

``````matlab
setpref('myToolboxDemo', 'lastFolder', tempdir());
setpref('myToolboxDemo', 'lastFolder', pwd());
setpref('myToolboxDemo', ["width", "height"], {640, 480});
getpref('myToolboxDemo', 'lastFolder')
getpref('myToolboxDemo', {'width', 'height'})
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:rmpref>)[rmpref];, #nlink(<core:prefdir>)[prefdir];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
