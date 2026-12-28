#import "nelson_help.typ": *

= netcdf.inqDimID <netcdf:netcdf_inqDimID>

Retourne l'identifiant d'une dimension netCDF.

== Syntaxe

- #raw("dimid = netcdf.inqDimID(ncid, dimname)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ dimid: Identifiant numérique d'une dimension netCDF.
/ dimname: Dimension name.
/ dimlen: Dimension length or NC\_UNLIMITED.

== Argument de sortie

/ dimid: Identifiant numérique de la dimension netCDF.

== Description

netcdf.inqDimID expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqDimID.

``````matlab
filename = [tempdir(), 'help_netcdf_inqDimID.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.defDim(ncid, 'x', 3);
dimid = netcdf.inqDimID(ncid, 'x');
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_defVar>)[netcdf.defVar];, #nlink(<netcdf:netcdf_inq>)[netcdf.inq];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
