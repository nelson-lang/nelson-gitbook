#import "nelson_help.typ": *

= netcdf.endDef <netcdf:netcdf_endDef>

Termine le mode définition d'un fichier netCDF.

== Syntaxe

- #raw("netcdf.endDef(ncid)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ filename: Chemin du fichier netCDF à créer, ouvrir ou modifier.
/ mode: Mode numérique construit avec les constantes netCDF lorsque nécessaire.

== Argument de sortie

/ none: Cette fonction ne retourne pas de valeur.

== Description

netcdf.endDef expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.endDef.

``````matlab
filename = [tempdir(), 'help_netcdf_endDef.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.defDim(ncid, 'x', 3);
netcdf.endDef(ncid);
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
