#import "nelson_help.typ": *

= netcdf.inqGrpName <netcdf:netcdf_inqGrpName>

Retourne le nom d'un groupe netCDF.

== Syntaxe

- #raw("name = netcdf.inqGrpName(grpid)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ grpid: Group identifier.
/ name: Nom utilisé par l'opération netCDF.

== Argument de sortie

/ name: Nom retourné par la bibliothèque netCDF.

== Description

netcdf.inqGrpName expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqGrpName.

``````matlab
filename = [tempdir(), 'help_netcdf_inqGrpName.nc'];
mode = bitor(netcdf.getConstant('NC_CLOBBER'), netcdf.getConstant('NC_NETCDF4'));
ncid = netcdf.create(filename, mode);
gid = netcdf.defGrp(ncid, 'science');
name = netcdf.inqGrpName(gid);
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_create>)[netcdf.create];, #nlink(<netcdf:netcdf_defDim>)[netcdf.defDim];, #nlink(<netcdf:netcdf_defVar>)[netcdf.defVar];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
