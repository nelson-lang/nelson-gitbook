#import "nelson_help.typ": *

= gpuDeviceTable <gpu_engine:gpuDeviceTable>

Décrit les périphériques GPU dans une table.

== Syntaxe

- #raw("t = gpuDeviceTable()");

== Argument de sortie

/ t: une table avec une ligne par périphérique : Index, Name, Vendor, Backend, MaxBufferSize, DeviceAvailable et DeviceSelected.

== Description

#strong[gpuDeviceTable()]; liste le périphérique GPU utilisé. Nelson pilote un seul périphérique à la fois : la table a une ligne.


== Exemple

``````matlab
if canUseGPU()
  t = gpuDeviceTable()
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<gpu_engine:gpuDeviceCount>)[gpuDeviceCount];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
