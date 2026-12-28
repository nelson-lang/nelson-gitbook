#import "nelson_help.typ": *

= NFlow.ssp.export <nflow_ssp:NFlow.ssp.export>

Export an NFlow model as an SSP 1.0 or 2.0 package or description.

== Syntax

- #raw("NFlow.ssp.export(model, filename)");
- #raw("NFlow.ssp.export(model, filename, name, value, ...)");
- #raw("sspPath = NFlow.ssp.export(...)");
- #raw("[sspPath, report] = NFlow.ssp.export(...)");

== Input argument

/ model: a string scalar or character vector: a #strong[.nflow]; file or the name of a loaded model.
/ filename: a string scalar or character vector: the SSP package (#strong[.ssp];) or system structure description (#strong[.ssd];) to write.
/ 'SSPVersion': #strong['1.0']; or #strong['2.0'];. Default: the version of the SSP file the model was imported from, else #strong['2.0'];.
/ 'Tolerant': #strong[false]; (default): content that SSP 1.0 cannot represent raises an error and nothing is written. #strong[true];: that content is mapped to the nearest SSP 1.0 construct or removed, and reported.
/ 'Embed': #strong[true]; (default): a package also holds the model under #strong[extra\/org.nelson.nflow\/];. #strong[false];: it does not.
/ 'Validate': #strong[true]; (default): the written files are checked with #strong[NFlow.ssp.validate];, and an invalid result raises an error.
/ 'Name': the name of the root system. Default: the system name of the imported SSP file, else the model name, else the name of the model file.

== Output argument

/ sspPath: a character vector: the full path of the written file.
/ report: structure array {level, code, message, where}: what was converted (#strong['info'];) and what was approximated or not exported (#strong['warning'];). Without this output, warnings are printed.

== Description

#strong[NFlow.ssp.export]; writes the structure of an NFlow model as an SSP file. It is the inverse of #strong[NFlow.ssp.import];: a model imported from an SSP file is written back with the same systems, components, connectors, connections, parameters and settings.

 #strong[Systems and ports.]; The model is the root system and each subsystem that holds FMU blocks or other subsystems is a nested system. Inport and Outport blocks are the input and output connectors of their system, in #strong[Port]; order and named by their #strong[name]; parameter (else the block id), with the data type (#strong[double]; is Float64, #strong[single]; Float32, #strong[intN]; and #strong[uintN]; IntN and UIntN, #strong[boolean]; Boolean, #strong[string]; String), the dimensions, the description and the unit of the port; a unit is written when the model defines it. At the root, a To Workspace block fed by a component is an output connector named after its variable.

 #strong[Components.]; An FMU block is a component that refers to its FMU, copied once to #strong[resources\/];; an FMU block of Model Exchange type has the #strong[ModelExchange]; implementation. The connectors of a component are the inputs, outputs and parameters of the FMU, with their exact types; when the block names its ports with FMU variables (an imported component declares only the connectors it uses), only those inputs and outputs are written, so that the block keeps its ports when the file is imported again. An FMU block with #strong[interfaceType]; #strong['scheduledExecution']; has the #strong[ScheduledExecution]; implementation. A clock variable is a Clock connector with its interval, and a clocked variable names its clocks (#strong[Clock]; elements of the connector). The parameter values of the block are written to #strong[resources\/\<component\>.ssv];. A #strong[modelica]; block is a component of type #strong[text\/x-modelica; path\=\<model\>]; whose source is its Modelica file (its inline text is written to a file), with its named ports and parameter values. A subsystem imported from a component without model is a component without source. Any other subsystem is compiled to an FMI 3.0 FMU component. A model made of NFlow blocks only is one FMI 3.0 component whose connectors are the Inports and Outports of the model. A Model Reference block (#strong[ModelReference];) is a component of type application\/x-ssp-package: the referenced model is exported as its own package under resources, and its model arguments are the parameter binding of the component. A Variant Subsystem whose choices make the whole root of the model (with its ports) gives one variant .ssd per choice, the active one being SystemStructure.ssd; elsewhere only the active choice is exported (diagnostic #strong[variantResolved];).

 #strong[Connections.]; Wires between components and ports are connections. The Gain and Bias blocks of a linear transformation, the lookup tables of a mapping and the unit conversions created by #strong[NFlow.ssp.import]; are written back as transformations, and so is a Unit Conversion block; a unit conversion is implied by the units of the two connectors when both are defined, and needs no transformation. Goto and From labels inside a system are followed, the labels of the signal dictionary entries and local connectors created by #strong[NFlow.ssp.import]; included: they become direct connections. The typed model parameters (with their data type, unit and description) and the model variables with a numeric value are the parameter connectors of the root system, with their values in its parameter binding. The calculated-parameter links of FMU blocks (#strong[parameterSources];) are written as parameter connections, and the FMU connectors keep their kind (#strong[calculatedParameter]; included).

 #strong[Settings.]; The start time and stop time of the model are the default experiment. The solver, sample time, tolerances and iterative coupling settings are written in an annotation of type #strong[org.nelson.nflow];, which #strong[NFlow.ssp.import]; reads back; so is the #strong[SampleTime]; of an FMU block, in the annotation of its component. The attributes, units, enumerations and annotations of another tool recorded at import are written back, as well as the #strong[MetaData]; and #strong[Signature]; elements of the description and of its root system, with the files they refer to.

 #strong[Embedded model.]; A package holds the model under #strong[extra\/org.nelson.nflow\/]; with a #strong[manifest.json]; file that records the signature of the written structure. #strong[NFlow.ssp.import]; with #strong['Embedded']; set to #strong[true]; gives back that model while the structure of the package is unchanged; the paths of the FMUs refer to the copy of the package.

 The file is first written as SSP 2.0, then converted to the requested version by #strong[NFlow.ssp.write];: SSP 1.0 has no component without source, no array connector, no clock and no 64-bit value out of the 32-bit range. The connections to the connectors of a system itself are kept.

 #strong[Interoperability.]; The packages written in SSP 1.0 and 2.0 are checked against two other SSP tools: they conform to their schemas, are read by them and give the same trajectories. A system of FMI 3.0 FMUs that neither tool simulates as a whole is checked by running its FMUs in one of them under a master that applies the connections of the package, unit conversions and linear transformations included (test test\_ssp\_crossvalidation of the nflow\_ssp module, which runs when these tools are installed).


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Examples

Import a description, then export it as SSP 2.0 and SSP 1.0

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'demo.ssd');
txt = ['<ssd:SystemStructureDescription version="1.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="demo"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Real unit="degC"/></ssd:Connector>', ...
  '<ssd:Connector name="T" kind="output"><ssc:Real unit="K"/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Real/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="T"/>', ...
  '<ssd:Connection startConnector="u" endConnector="y"><ssc:LinearTransformation factor="2" offset="1"/></ssd:Connection>', ...
  '</ssd:Connections></ssd:System>', ...
  '<ssd:Units><ssc:Unit name="K"><ssc:BaseUnit K="1"/></ssc:Unit>', ...
  '<ssc:Unit name="degC"><ssc:BaseUnit K="1" offset="273.15"/></ssc:Unit></ssd:Units>', ...
  '<ssd:DefaultExperiment startTime="0" stopTime="1"/>', ...
  '</ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[p, ~] = NFlow.ssp.import(f);
s2 = NFlow.ssp.export(p, fullfile(d, 'demo2.ssp'), 'SSPVersion', '2.0');
info = NFlow.ssp.read(s2);
info.version
info.resources
s1 = NFlow.ssp.export(p, fullfile(d, 'demo1.ssp'), 'SSPVersion', '1.0', 'Embed', false);
NFlow.ssp.validate(s1)
rmdir(d, 's');
``````

Give back the embedded model of an exported package

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'gain.ssd');
txt = ['<ssd:SystemStructureDescription version="2.0" name="gain"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="gain"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Float64/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"><ssc:LinearTransformation factor="3"/></ssd:Connection>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[p, ~] = NFlow.ssp.import(f);
e = NFlow.ssp.export(p, fullfile(d, 'gain.ssp'));
[q, report] = NFlow.ssp.import(e, d, 'Name', 'gain_back', 'Embedded', true);
report(end).code
rmdir(d, 's');
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_ssp:NFlow.ssp.compose>)[NFlow.ssp.compose];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
