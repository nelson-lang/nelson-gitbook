#import "nelson_help.typ": *

= netcdf.getConstant <netcdf:netcdf_getConstant>

Retourne la valeur numérique d'une constante netCDF.

== Syntaxe

- #raw("value = netcdf.getConstant(name)");

== Argument d'entrée

/ arguments: Input arguments follow the syntax shown above. File and group identifiers are numeric values returned by netCDF open, create, group, dimension, and variable definition calls. Named netCDF constants can be obtained with netcdf.getConstant.

== Argument de sortie

/ value: Valeur retournée par l'opération netCDF.

== Description

netcdf.getConstant expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.getConstant.

``````matlab
mode = netcdf.getConstant('NC_CLOBBER')
``````


== Voir aussi

#nlink(<netcdf:netcdf_getConstantNames>)[netcdf.getConstantNames];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
