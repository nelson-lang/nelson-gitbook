#import "nelson_help.typ": *

= netcdf <netcdf:netcdf>

Interface bas niveau du paquet NetCDF.

== Syntaxe

- #raw("netcdf.method(...)");
- #raw("netcdf.getConstant(name)");

== Argument d'entrée

/ method: nom d'une opération NetCDF bas niveau statique.
/ name: nom de constante accepté par getConstant.

== Argument de sortie

/ varargout: sorties renvoyées par l'opération bas niveau sélectionnée.

== Description

netcdf est une classe qui regroupe les opérations NetCDF bas niveau sous forme de méthodes statiques.

 Utilisez les fonctions haut niveau ncinfo, ncread, ncwrite et fonctions associées lorsque cela convient a la tâche.


== Fonction(s) utilisée(s)

NetCDF C library

== Exemple

Interroger la version de la bibliothèque NetCDF liée.

``````matlab
versionText = netcdf.inqLibVers()
``````


== Voir aussi

#nlink(<netcdf:ncinfo>)[ncinfo];, #nlink(<netcdf:ncread>)[ncread];, #nlink(<netcdf:ncwrite>)[ncwrite];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
