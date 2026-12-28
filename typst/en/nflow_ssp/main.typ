#import "nelson_help.typ": *

= NFlow SSP

The NFlow SSP module reads, validates and writes files of the #strong[System Structure and Parameterization]; standard (SSP), versions #strong[1.0]; and #strong[2.0];, and converts them to and from NFlow models.

 An SSP file describes a system made of components (usually FMUs), their connectors and the connections between them, with parameter values, parameter mappings, signal dictionaries, units and a default experiment. A package (#strong[.ssp];) is a ZIP archive that holds the descriptions (#strong[.ssd];) and the component models.

 
#table(
  columns: 2,
  table.header([Area], [Main entries], ),
  [Standard level: read, write, validate], [#strong[NFlow.ssp.read];, #strong[NFlow.ssp.write];, #strong[NFlow.ssp.validate];], 
  [Conversion to an NFlow model], [#strong[NFlow.ssp.import];], 
  [Conversion from an NFlow model], [#strong[NFlow.ssp.export];], 
  [Summary of a package], [#strong[NFlow.ssp.info];], 
  [Composition of NFlow models], [#strong[NFlow.ssp.compose];], 
  [Parameter set files (.ssv)], [#strong[NFlow.ssp.readSsv];, #strong[NFlow.ssp.writeSsv];], 
)
 #strong[Versions.]; Each file is read and written in its own version without loss: annotations, metadata and vendor extensions are kept. SSP 1.0 content upgrades to SSP 2.0 as is. SSP 2.0 content is written as SSP 1.0 when it has an SSP 1.0 equivalent; by default #strong[NFlow.ssp.write]; refuses content that SSP 1.0 cannot represent, and its #strong['Tolerant']; option drops that content and records it in the file so that a later SSP 2.0 write restores it.

 The XML schemas of the standard ship with the module, under #strong[resources\/schema];.

== Functions

- #nlink(<nflow_ssp:NFlow.ssp.compose>)[NFlow.ssp.compose]: Compose NFlow models into an SSP package.
- #nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export]: Export an NFlow model as an SSP 1.0 or 2.0 package or description.
- #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import]: Import an SSP 1.0 or 2.0 package or description as an NFlow model.
- #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info]: Summary of an SSP package or system structure description.
- #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read]: Read an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).
- #nlink(<nflow_ssp:NFlow.ssp.readSsv>)[NFlow.ssp.readSsv]: Read the parameter values of a parameter set file (.ssv).
- #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate]: Validate an SSP file against the SSP 1.0 or 2.0 schemas and structural rules.
- #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write]: Write an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).
- #nlink(<nflow_ssp:NFlow.ssp.writeSsv>)[NFlow.ssp.writeSsv]: Write parameter values as a parameter set file (.ssv).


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
