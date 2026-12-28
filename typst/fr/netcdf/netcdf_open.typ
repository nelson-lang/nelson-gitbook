#import "nelson_help.typ": *

= netcdf.open <netcdf:netcdf_open>

Ouvre une source de données netCDF.

== Syntaxe

- #raw("ncid = netcdf.open(filename, mode)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ filename: Chemin du fichier netCDF à créer, ouvrir ou modifier.
/ mode: Mode numérique construit avec les constantes netCDF lorsque nécessaire.

== Argument de sortie

/ ncid: Identifiant numérique du fichier ou groupe netCDF.

== Description

netcdf.open expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.open.

``````matlab
filename = [tempdir(), 'help_netcdf_open.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.close(ncid);
ncid = netcdf.open(filename, netcdf.getConstant('NC_NOWRITE'));
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_create>)[netcdf.create];, #nlink(<netcdf:netcdf_open>)[netcdf.open];, #nlink(<netcdf:netcdf_close>)[netcdf.close];, #nlink(<netcdf:netcdf_getConstant>)[netcdf.getConstant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
