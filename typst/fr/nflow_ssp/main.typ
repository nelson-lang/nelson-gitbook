#import "nelson_help.typ": *

= NFlow SSP

Le module NFlow SSP lit, valide et écrit les fichiers du standard #strong[System Structure and Parameterization]; (SSP), versions #strong[1.0]; et #strong[2.0];, et les convertit depuis et vers des modèles NFlow.

 Un fichier SSP décrit un système fait de composants (en général des FMU), de leurs connecteurs et des connexions entre eux, avec des valeurs de paramètres, des correspondances de paramètres, des dictionnaires de signaux, des unités et une expérience par défaut. Un paquet (#strong[.ssp];) est une archive ZIP qui contient les descriptions (#strong[.ssd];) et les modèles des composants.

 
#table(
  columns: 2,
  table.header([Domaine], [Fonctions principales], ),
  [Niveau standard : lecture, écriture, validation], [#strong[NFlow.ssp.read];, #strong[NFlow.ssp.write];, #strong[NFlow.ssp.validate];], 
  [Conversion en modèle NFlow], [#strong[NFlow.ssp.import];], 
  [Conversion depuis un modèle NFlow], [#strong[NFlow.ssp.export];], 
  [Résumé d'un paquet], [#strong[NFlow.ssp.info];], 
  [Composition de modèles NFlow], [#strong[NFlow.ssp.compose];], 
  [Fichiers de jeux de paramètres (.ssv)], [#strong[NFlow.ssp.readSsv];, #strong[NFlow.ssp.writeSsv];], 
)
 #strong[Versions.]; Chaque fichier est lu et écrit dans sa propre version sans perte : annotations, métadonnées et extensions propriétaires sont conservées. Un contenu SSP 1.0 passe tel quel en SSP 2.0. Un contenu SSP 2.0 est écrit en SSP 1.0 lorsqu'il a un équivalent SSP 1.0 ; par défaut #strong[NFlow.ssp.write]; refuse un contenu que SSP 1.0 ne sait pas représenter, et son option #strong['Tolerant']; abandonne ce contenu en l'enregistrant dans le fichier pour qu'une écriture SSP 2.0 ultérieure le restaure.

 Les schémas XML du standard sont fournis avec le module, sous #strong[resources\/schema];.

== Functions

- #nlink(<nflow_ssp:NFlow.ssp.compose>)[NFlow.ssp.compose]: Compose des modèles NFlow en un paquet SSP.
- #nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export]: Exporte un modèle NFlow en paquet ou description SSP 1.0 ou 2.0.
- #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import]: Importe un paquet ou une description SSP 1.0 ou 2.0 comme modèle NFlow.
- #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info]: Résumé d'un paquet SSP ou d'une description de structure système.
- #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read]: Lit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).
- #nlink(<nflow_ssp:NFlow.ssp.readSsv>)[NFlow.ssp.readSsv]: Lit les valeurs de paramètres d'un fichier de jeu de paramètres (.ssv).
- #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate]: Valide un fichier SSP selon les schémas SSP 1.0 ou 2.0 et les règles de structure.
- #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write]: Écrit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).
- #nlink(<nflow_ssp:NFlow.ssp.writeSsv>)[NFlow.ssp.writeSsv]: Écrit des valeurs de paramètres dans un fichier de jeu de paramètres (.ssv).


#nested[
#pagebreak(weak: true)
#include "NFlow.ssp.compose.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.export.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.import.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.info.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.read.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.readSsv.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.validate.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.write.typ"
#pagebreak(weak: true)
#include "NFlow.ssp.writeSsv.typ"
]
