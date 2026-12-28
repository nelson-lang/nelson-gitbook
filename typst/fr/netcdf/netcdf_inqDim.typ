#import "nelson_help.typ": *

= netcdf.inqDim <netcdf:netcdf_inqDim>

Retourne le nom et la longueur d'une dimension netCDF.

== Syntaxe

- #raw("[dimname, dimlen] = netcdf.inqDim(ncid, dimid)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ dimid: Identifiant numérique d'une dimension netCDF.
/ dimname: Dimension name.
/ dimlen: Dimension length or NC\_UNLIMITED.

== Argument de sortie

/ \[dimname, dimlen\]: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.inqDim expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqDim.

``````matlab
filename = [tempdir(), 'help_netcdf_inqDim.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
dimid = netcdf.defDim(ncid, 'x', 3);
[name, len] = netcdf.inqDim(ncid, dimid);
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
