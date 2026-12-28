#import "nelson_help.typ": *

= addpref <preferences:addpref>

Ajoute de nouvelles préférences persistantes.

== Syntaxe

- #raw("addpref(group, pref, value)");
- #raw("addpref(group, {pref1, ..., prefN}, {value1, ..., valueN})");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.
/ value: n'importe quelle valeur lorsque pref est un seul nom, ou un tableau de cellules contenant une valeur par nom lorsque pref contient plusieurs noms.

== Description

#strong[addpref(group, pref, value)]; crée la préférence #strong[pref]; dans #strong[group]; et y enregistre #strong[value];. Le groupe est créé s'il n'existe pas encore.

 La valeur peut être de tout type que Nelson sait sauvegarder (numérique, logique, texte, cellule, structure, ...). Les préférences sont écrites immédiatement dans le fichier #strong[preferences.nh5]; du répertoire des préférences (voir #strong[prefdir];) : elles restent donc disponibles lors de la session Nelson suivante.

 #strong[addpref]; n'écrase rien : une erreur est levée si l'une des préférences existe déjà dans le groupe. Utilisez #strong[setpref]; pour créer ou remplacer une préférence.

 Lorsque plusieurs noms sont donnés, #strong[value]; doit être un tableau de cellules ayant le même nombre d'éléments, sinon une erreur est levée.


== Exemple

Crée un groupe avec deux préférences, les relit, puis supprime le groupe.

``````matlab
addpref('myToolboxDemo', 'tolerance', 1e-6);
addpref('myToolboxDemo', {'name', 'verbose'}, {'solver', true});
values = getpref('myToolboxDemo', {'tolerance', 'name', 'verbose'})
try
  addpref('myToolboxDemo', 'tolerance', 1e-3);
catch err
  disp(err.message)
end
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:rmpref>)[rmpref];, #nlink(<core:prefdir>)[prefdir];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
