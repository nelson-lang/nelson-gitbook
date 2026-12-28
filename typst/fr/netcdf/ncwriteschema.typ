#import "nelson_help.typ": *

= ncwriteschema <netcdf:ncwriteschema>

Ajoute des définitions de schéma dans un fichier netCDF.

== Syntaxe

- #raw("ncwriteschema(filename, schema)");

== Argument d'entrée

/ filename: Chemin du fichier netCDF à créer, ouvrir ou modifier.
/ schema: Structure décrivant dimensions, variables, groupes et attributs. Elle peut suivre la forme retournée par ncinfo lorsque c'est applicable.

== Argument de sortie

/ none: Cette fonction ne retourne pas de valeur.

== Description

ncwriteschema crée les définitions de schéma décrites par une structure Nelson.

 Elle sert à reproduire une organisation de métadonnées avant d'écrire les données des variables.


== Exemple

Exemple copiable pour ncwriteschema.

``````matlab
source = [tempdir(), 'help_ncwriteschema_source.nc'];
target = [tempdir(), 'help_ncwriteschema_target.nc'];
nccreate(source, 'temperature', 'Dimensions', {'x', 3});
info = ncinfo(source);
ncwriteschema(target, info);
copyInfo = ncinfo(target);
copyInfo.Variables(1).Name
``````


== Voir aussi

#nlink(<netcdf:ncinfo>)[ncinfo];, #nlink(<netcdf:nccreate>)[nccreate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
