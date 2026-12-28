#import "nelson_help.typ": *

= netcdf.inqAtt <netcdf:netcdf_inqAtt>

Retourne les informations d'un attribut netCDF.

== Syntaxe

- #raw("[xtype, len] = netcdf.inqAtt(ncid, varid, attname)");

== Argument d'entrée

/ ncid: Identifiant numérique d'un fichier ou groupe netCDF ouvert.
/ varid: Identifiant numérique d'une variable netCDF.
/ attname: Nom de l'attribut netCDF.
/ attvalue: Attribute value.

== Argument de sortie

/ \[xtype, len\]: Valeur retournée par la syntaxe indiquée ci-dessus.

== Description

netcdf.inqAtt expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.inqAtt.

``````matlab
filename = [tempdir(), 'help_netcdf_inqAtt.nc'];
ncid = netcdf.create(filename, netcdf.getConstant('NC_CLOBBER'));
netcdf.putAtt(ncid, netcdf.getConstant('NC_GLOBAL'), 'title', 'sample file');
[xtype, len] = netcdf.inqAtt(ncid, netcdf.getConstant('NC_GLOBAL'), 'title');
netcdf.close(ncid);
``````


== Voir aussi

#nlink(<netcdf:netcdf_putVar>)[netcdf.putVar];, #nlink(<netcdf:netcdf_getConstant>)[netcdf.getConstant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
