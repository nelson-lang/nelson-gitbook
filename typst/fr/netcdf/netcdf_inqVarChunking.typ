#import "nelson_help.typ": *

= netcdf.inqVarChunking <netcdf:netcdf_inqVarChunking>

Retourne le decoupage en blocs d'une variable netCDF.

== Syntaxe

- #raw("[storage, chunksizes] = netcdf.inqVarChunking(ncid, varid)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ varid: Identifiant numérique d'une variable netCDF.
/ storage: Mode de stockage de la variable netCDF.
/ chunksizes: Tailles de blocs pour chaque dimension de la variable.
/ fillValue: Valeur de remplissage associée à une variable.

== Argument de sortie

/ \[storage, chunksizes\]: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.inqVarChunking expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqVarChunking.

``````matlab
filename = [tempdir(), 'help_netcdf_inqVarChunking.nc'];
mode = bitor(netcdf.getConstant('NC_CLOBBER'), netcdf.getConstant('NC_NETCDF4'));
ncid = netcdf.create(filename, mode);
dimid = netcdf.defDim(ncid, 'x', 4);
varid = netcdf.defVar(ncid, 'temperature', netcdf.getConstant('NC_DOUBLE'), dimid);
netcdf.defVarChunking(ncid, varid, netcdf.getConstant('NC_CHUNKED'), 2);
[storage, chunks] = netcdf.inqVarChunking(ncid, varid);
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
