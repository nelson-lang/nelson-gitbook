#import "nelson_help.typ": *

= netcdf.getChunkCache <netcdf:netcdf_getChunkCache>

Retourne les réglages par défaut du cache de blocs netCDF.

== Syntaxe

- #raw("[size, nelems, preemption] = netcdf.getChunkCache()");

== Argument d'entrée

/ none: Cette fonction ne requiert aucun argument d'entrée.

== Argument de sortie

/ size: Cache size in bytes.
/ nelems: Number of cache elements.
/ preemption: Preemption policy value.

== Description

netcdf.getChunkCache expose une opération bas niveau de la bibliothèque netCDF.

 Ces fonctions utilisent des identifiants numériques et suivent les conventions netCDF, notamment pour les indices, les modes et les constantes.


== Exemple

Exemple copiable pour netcdf.getChunkCache.

``````matlab
[cacheSize, nelems, preemption] = netcdf.getChunkCache()
``````


== Voir aussi

#nlink(<netcdf:netcdf_setChunkCache>)[netcdf.setChunkCache];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
