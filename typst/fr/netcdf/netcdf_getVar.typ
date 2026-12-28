#import "nelson_help.typ": *

= netcdf.getVar <netcdf:netcdf_getVar>

Lit les données d'une variable netCDF.

== Syntaxe

- #raw("data = netcdf.getVar(ncid, varid)");
- #raw("data = netcdf.getVar(ncid, varid, start, count, stride)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ varid: Identifiant numérique d'une variable netCDF.
/ varname: Nom de la variable netCDF.
/ xtype: Constante numérique de type netCDF.
/ dimids: Identifiant de dimension ou vecteur d'identifiants.
/ data: Tableau Nelson à lire ou à écrire.

== Argument de sortie

/ data: Données lues depuis la variable ou l'attribut netCDF.

== Description

netcdf.getVar expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.getVar.

``````matlab
filename = [tempdir(), 'help_netcdf_getVar.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
dimid = netcdf.defDim(ncid, 'x', 3);
varid = netcdf.defVar(ncid, 'temperature', netcdf.getConstant('NC_DOUBLE'), dimid);
netcdf.endDef(ncid);
netcdf.putVar(ncid, varid, [1 2 3]);
data = netcdf.getVar(ncid, varid);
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
