#import "nelson_help.typ": *

= netcdf.defVar <netcdf:netcdf_defVar>

Crée une variable netCDF.

== Syntaxe

- #raw("varid = netcdf.defVar(ncid, varname, xtype, dimids)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ varid: Identifiant numérique d'une variable netCDF.
/ varname: Nom de la variable netCDF.
/ xtype: Constante numérique de type netCDF.
/ dimids: Identifiant de dimension ou vecteur d'identifiants.
/ data: Tableau Nelson à lire ou à écrire.

== Argument de sortie

/ varid: Identifiant numérique de la variable netCDF.

== Description

netcdf.defVar expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.defVar.

``````matlab
filename = [tempdir(), 'help_netcdf_defVar.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
dimid = netcdf.defDim(ncid, 'x', 3);
varid = netcdf.defVar(ncid, 'temperature', netcdf.getConstant('NC_DOUBLE'), dimid);
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_defDim>)[netcdf.defDim];, #nlink(<netcdf:netcdf_putAtt>)[netcdf.putAtt];, #nlink(<netcdf:netcdf_getConstant>)[netcdf.getConstant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
