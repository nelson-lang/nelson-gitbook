#import "nelson_help.typ": *

= netcdf.inqVarFill <netcdf:netcdf_inqVarFill>

Retourne la valeur de remplissage d'une variable netCDF.

== Syntaxe

- #raw("[noFillMode, fillValue] = netcdf.inqVarFill(ncid, varid)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ varid: Identifiant numérique d'une variable netCDF.
/ storage: Mode de stockage de la variable netCDF.
/ chunksizes: Tailles de blocs pour chaque dimension de la variable.
/ fillValue: Valeur de remplissage associée à une variable.

== Argument de sortie

/ \[noFillMode, fillValue\]: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.inqVarFill expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqVarFill.

``````matlab
filename = [tempdir(), 'help_netcdf_inqVarFill.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
dimid = netcdf.defDim(ncid, 'x', 3);
varid = netcdf.defVar(ncid, 'temperature', netcdf.getConstant('NC_DOUBLE'), dimid);
netcdf.defVarFill(ncid, varid, 0, -999);
[noFill, fillValue] = netcdf.inqVarFill(ncid, varid);
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_defVar>)[netcdf.defVar];, #nlink(<netcdf:netcdf_endDef>)[netcdf.endDef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
