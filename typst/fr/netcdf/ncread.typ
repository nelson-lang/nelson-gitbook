#import "nelson_help.typ": *

= ncread <netcdf:ncread>

Lit les données d'une variable netCDF.

== Syntaxe

- #raw("data = ncread(filename, varname)");
- #raw("data = ncread(filename, varname, start, count)");
- #raw("data = ncread(filename, varname, start, count, stride)");

== Argument d'entrée

/ filename: Chemin du fichier netCDF à créer, ouvrir ou modifier.
/ varname: Nom de la variable netCDF.
/ start: Position de départ. Les fonctions haut niveau utilisent une indexation Nelson a base un; les fonctions bas niveau suivent les conventions netCDF.
/ count: Nombre d'éléments à lire ou à écrire dans chaque dimension.
/ stride: Pas de lecture ou d'écriture dans chaque dimension.

== Argument de sortie

/ data: Données lues depuis la variable ou l'attribut netCDF.

== Description

ncread lit les données d'une variable depuis une source netCDF.

 Les arguments optionnels start, count et stride permettent de lire un sous-ensemble des données.


== Exemple

Exemple copiable pour ncread.

``````matlab
filename = [tempdir(), 'help_ncread.nc'];
nccreate(filename, 'temperature', 'Dimensions', {'x', 4});
ncwrite(filename, 'temperature', [10 20 30 40]);
data = ncread(filename, 'temperature', 2, 2)
``````


== Voir aussi

#nlink(<netcdf:nccreate>)[nccreate];, #nlink(<netcdf:ncwrite>)[ncwrite];, #nlink(<netcdf:ncinfo>)[ncinfo];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
