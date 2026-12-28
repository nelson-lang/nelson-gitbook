#import "nelson_help.typ": *

= netcdf.inqUserType <netcdf:netcdf_inqUserType>

Retourne les informations d'un type utilisateur netCDF.

== Syntaxe

- #raw("[name, size, baseType, nfields, classid] = netcdf.inqUserType(ncid, xtype)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ xtype: Constante numérique de type netCDF.
/ typeName: Nom du type utilisateur netCDF.
/ baseType: Type de base d'un type utilisateur netCDF.

== Argument de sortie

/ \[name, size, baseType, nfields, classid\]: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.inqUserType expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqUserType.

``````matlab
filename = [tempdir(), 'help_netcdf_inqUserType.nc'];
mode = bitor(netcdf.getConstant('NC_CLOBBER'), netcdf.getConstant('NC_NETCDF4'));
ncid = netcdf.create(filename, mode);
typeid = netcdf.defVlen(ncid, 'sample_vlen', netcdf.getConstant('NC_DOUBLE'));
[name, sizeValue, baseType, nfields, classId] = netcdf.inqUserType(ncid, typeid);
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_getConstant>)[netcdf.getConstant];, #nlink(<netcdf:netcdf_defVar>)[netcdf.defVar];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
