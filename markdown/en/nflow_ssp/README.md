# NFlow SSP


    
The NFlow SSP module reads, validates and writes files of the **System Structure and Parameterization** standard (SSP), versions **1.0** and **2.0**, and converts them to and from NFlow models.

    
An SSP file describes a system made of components (usually FMUs), their connectors and the connections between them, with parameter values, parameter mappings, signal dictionaries, units and a default experiment. A package (**.ssp**) is a ZIP archive that holds the descriptions (**.ssd**) and the component models.

    
| Area | Main entries |
| --- | --- |
| Standard level: read, write, validate | **NFlow.ssp.read**, **NFlow.ssp.write**, **NFlow.ssp.validate** |
| Conversion to an NFlow model | **NFlow.ssp.import** |
| Conversion from an NFlow model | **NFlow.ssp.export** |
| Summary of a package | **NFlow.ssp.info** |
| Composition of NFlow models | **NFlow.ssp.compose** |
| Parameter set files (.ssv) | **NFlow.ssp.readSsv**, **NFlow.ssp.writeSsv** |


    
**Versions.** Each file is read and written in its own version without loss: annotations, metadata and vendor extensions are kept. SSP 1.0 content upgrades to SSP 2.0 as is. SSP 2.0 content is written as SSP 1.0 when it has an SSP 1.0 equivalent; by default **NFlow.ssp.write** refuses content that SSP 1.0 cannot represent, and its **'Tolerant'** option drops that content and records it in the file so that a later SSP 2.0 write restores it.

    
The XML schemas of the standard ship with the module, under **resources/schema**.

  

## Functions

- [NFlow.ssp.compose](NFlow.ssp.compose.md) - Compose NFlow models into an SSP package.
- [NFlow.ssp.export](NFlow.ssp.export.md) - Export an NFlow model as an SSP 1.0 or 2.0 package or description.
- [NFlow.ssp.import](NFlow.ssp.import.md) - Import an SSP 1.0 or 2.0 package or description as an NFlow model.
- [NFlow.ssp.info](NFlow.ssp.info.md) - Summary of an SSP package or system structure description.
- [NFlow.ssp.read](NFlow.ssp.read.md) - Read an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).
- [NFlow.ssp.readSsv](NFlow.ssp.readSsv.md) - Read the parameter values of a parameter set file (.ssv).
- [NFlow.ssp.validate](NFlow.ssp.validate.md) - Validate an SSP file against the SSP 1.0 or 2.0 schemas and structural rules.
- [NFlow.ssp.write](NFlow.ssp.write.md) - Write an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).
- [NFlow.ssp.writeSsv](NFlow.ssp.writeSsv.md) - Write parameter values as a parameter set file (.ssv).

