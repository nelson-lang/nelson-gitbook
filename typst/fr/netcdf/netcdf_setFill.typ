#import "nelson_help.typ": *

= netcdf.setFill <netcdf:netcdf_setFill>

Définit le mode de remplissage netCDF.

== Syntaxe

- #raw("oldMode = netcdf.setFill(ncid, fillmode)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ filename: Chemin du fichier netCDF à créer, ouvrir ou modifier.
/ mode: Mode numérique construit avec les constantes netCDF lorsque nécessaire.

== Argument de sortie

/ oldMode: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.setFill expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.setFill.

``````matlab
filename = [tempdir(), 'help_netcdf_setFill.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
oldFill = netcdf.setFill(ncid, netcdf.getConstant('NC_NOFILL'));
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
