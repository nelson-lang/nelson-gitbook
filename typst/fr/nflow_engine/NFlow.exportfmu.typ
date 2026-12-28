#import "nelson_help.typ": *

= NFlow.exportfmu <nflow_engine:NFlow.exportfmu>

Exporte un modèle nflow en FMU source FMI 3.0 Co-Simulation.

== Syntaxe

- #raw("fmuPath = NFlow.exportfmu(modelFile)");
- #raw("fmuPath = NFlow.exportfmu(modelFile, destinationDirectory)");

== Argument d'entrée

/ modelFile: une chaîne : chemin du fichier .nflow.
/ destinationDirectory: une chaîne : répertoire de destination. Défaut : le répertoire du modèle.

== Argument de sortie

/ fmuPath: une chaîne : chemin complet de l'archive .fmu générée.

== Description

#strong[NFlow.exportfmu]; génère le modèle en C via le pipeline de génération partage (mêmes gates et diagnostics que #strong[nflow\_codegenerate];, passés interpréteur incluses, donc les îlots acausaux linéaires s'exportent aussi), l'enveloppe d'une interface FMI 3.0 Co-Simulation, et empaquete #raw("modelDescription.xml"); plus les sources C dans un FMU source #raw("<model>.fmu");.

 Les label sources externes deviennent des entrées FMU et les label sinks externes des sorties FMU. Seuls les signaux Float64 sont supportés a la frontière du FMU ; les constructions conditionnelles au-dela des gates abaisses et les blocs FMU \/ nelsonFunction sont rejetés avec un message type.


== Exemple

Exporter un modèle et récupérer le chemin de l'archive.

``````matlab
% fmu = NFlow.exportfmu('C:/models/lowpass.nflow', tempdir());
``````


== Voir aussi

#nlink(<nflow_engine:nflow_codegenerate>)[nflow\_codegenerate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
