#import "nelson_help.typ": *

= NFlow.ssp.import <nflow_ssp:NFlow.ssp.import>

Import an SSP 1.0 or 2.0 package or description as an NFlow model.

== Syntax

- #raw("nflowPath = NFlow.ssp.import(filename)");
- #raw("nflowPath = NFlow.ssp.import(filename, destination)");
- #raw("nflowPath = NFlow.ssp.import(filename, destination, name, value, ...)");
- #raw("[nflowPath, report] = NFlow.ssp.import(...)");

== Input argument

/ filename: a string scalar or character vector: an SSP package (#strong[.ssp];) or a system structure description (#strong[.ssd];).
/ destination: a string scalar or character vector: the folder of the produced model. Default: the folder of #strong[filename];.
/ 'Variant': the root description of the package to import (default: #strong[SystemStructure.ssd];).
/ 'Strict': #strong[false]; (default). #strong[true];: any warning or error of the report raises an error and no model is written.
/ 'Implementation': #strong['CoSimulation']; (default) or #strong['ModelExchange'];: the FMU interface used for a component that does not choose one.
/ 'Name': the name of the #strong[.nflow]; file (default: the name of #strong[filename];).
/ 'Embedded': #strong[false]; (default). #strong[true];: a package written by #strong[NFlow.ssp.export]; whose structure is unchanged gives back the model it was exported from.
/ 'AllVariants': #strong[false]; (default). #strong[true];: every variant (root .ssd file) of a package becomes a choice of one Variant Subsystem block, the variant read by default being the active choice (label mode). The variants must declare the same inputs and outputs.
/ 'ModelReferences': #strong[false]; (default): a component that is an .ssp package is copied into the model as a subsystem. #strong[true];: it is imported as its own model file (named after the model and the component) and run by a Model Reference block; the parameter values of the component become its model arguments.

== Output argument

/ nflowPath: a character vector: the full path of the produced #strong[.nflow]; model.
/ report: structure array {level, code, message, where}: what was converted (#strong['info'];), approximated or not imported (#strong['warning'];), and what is missing (#strong['error'];). #strong[where]; is the dotted path of the system, element or connector. Without this output, warnings and errors are printed.

== Description

#strong[NFlow.ssp.import]; converts the system structure of an SSP file into a runnable NFlow model (format #strong[nflow-3];).

 #strong[Systems and ports.]; The root system becomes the model; each nested system, and each component whose source is another description, becomes a subsystem. The input connectors of a system become Inport blocks and its output connectors Outport blocks, numbered by #strong[Port]; in the order of the connectors and named after them (#strong[name];), with the data type, dimensions, unit and description of the connector. The outputs of the root system are also logged with To Workspace blocks named after the connector; when the root system has no output, the outputs of its elements are logged instead.

 #strong[Components.]; A component whose source is an FMU (FMI 2.0 or 3.0) becomes an FMU block whose ports are the inputs and outputs of the FMU that the component declares as connectors (all of them when it declares none): an input that it does not declare has no port and keeps its start value; its interface is the one the component declares, else the #strong['Implementation']; option, else the one the FMU provides. A Model Exchange component sets the solver of the model to #strong[ode45];. A Modelica component (type #strong[text\/x-modelica];, with the model named by its #strong[path]; parameter or by the file name) becomes a #strong[modelica]; block with the declared ports and parameter values: the model is compiled to an FMU when the model runs. A component without source, of another type, or whose model is missing becomes an empty subsystem with the declared ports, and is reported. Int64 and UInt64 outputs of a Co-Simulation FMU become exact 64-bit signals (#strong[outputDataTypes];). A ScheduledExecution component becomes an FMU block with #strong[interfaceType]; #strong['scheduledExecution'];; a periodic input clock of an FMU has no port. A component that is an .ssp package is a subsystem, or a Model Reference block with #strong['ModelReferences']; (diagnostic #strong[ModelReference];).

 #strong[Parameters.]; Parameter bindings (inline or in #strong[.ssv]; files, with their #strong[.ssm]; mappings and prefixes) set the parameter values of the FMU blocks; a binding of a system with a #strong[prefix]; such as #strong['Source.']; sets only the parameters of the element of that name; a binding of an outer system overrides an inner one. The parameters of the root system become typed model parameters (#strong[parameters];: name, value, data type, unit and description). A parameter connection copies its value; a parameter that drives a signal becomes a Constant block. A parameter connection between two FMU components (typically from a #strong[calculatedParameter];) becomes a link of the target block (#strong[parameterSources];, diagnostic #strong[parameterLink];): the value is read from the source FMU and set on the target while both are in initialization mode.

 #strong[Connections.]; A linear transformation becomes Gain and Bias blocks, a Boolean, integer or enumeration mapping a lookup table (nearest value, clipped), and the conversion between two units a Unit Conversion block when both units are known to it with the meaning the description gives them, else Gain and Bias blocks; these blocks carry a #strong[sspRole]; parameter. An output connector that nothing drives is set to 0 (#strong['undrivenOutput'];), and indexed connections and connections to unknown elements or connectors are not imported and are reported (#strong['invalidConnection'];). The report holds a #strong['linearTransformation']; or #strong['UnitConversion']; entry for each inserted block.

 #strong[Signal dictionaries.]; The entries of a signal dictionary are named signals: a connection to a signal dictionary reference becomes a Goto block, a connection from it a From block, with the tag #strong[\<dictionary\>.\<entry\>];. An entry of a dictionary defined at an outer level goes through an input or output port of the nested system; an entry that nothing writes is set to 0 and reported. A #strong[local]; connector of a system is a named signal of that system in the same way.

 #strong[Model settings.]; The start and stop times come from the default experiment (0 to 10 s without it). The solver and sample time (and the variable-step settings #strong[relTol];, #strong[absTol];, #strong[maxStep];, #strong[minStep];, #strong[initialStep];, #strong[zeroCrossControl];) are those written by NFlow in an #strong[org.nelson.nflow]; annotation, else a discrete solver with a 0.01 s sample time; the same annotation carries the iterative coupling settings (#strong[iterativeCoupling];, #strong[couplingMethod];, #strong[couplingMaxIter];, #strong[couplingTol];), and the sample time of an FMU block is read from the #strong[org.nelson.nflow]; annotation of its component. When FMU components form an algebraic loop and no coupling setting is given, iterative coupling is turned on and reported. The model metadata (#strong[metadata.ssp];) records the source file, its version, the variant and the name of each imported SSP element.

 The files of a package are copied to the folder #strong[\<name\>\_resources]; next to the model, and the FMU blocks refer to them there; the components of a description are used in place. A component model of a package that ships C sources but no binary for this platform is compiled in that copy with #strong[NFlow.fmi.build];, and the report holds an #strong['fmuBuilt']; entry; when it cannot be compiled, a #strong['fmuBuildFailed']; warning is given.

 #strong[Embedded model.]; With #strong['Embedded']; set to #strong[true];, a package that holds a model under #strong[extra\/org.nelson.nflow\/]; gives back that model when the signature recorded in its #strong[manifest.json]; matches the structure of the package; the report then holds an #strong['embeddedModel']; entry. Otherwise the description is imported and the report holds an #strong['embeddedModelOutdated']; entry.

 #strong[Example files.]; The #strong[examples]; folder of the #strong[nflow\_fmi]; module holds two SSP 2.0 descriptions that import and simulate: #strong[ReferenceFmus.ssd];, three FMI 3.0 components whose parameter values come from #strong[ReferenceFmus.ssv]; (demo #strong[ssp2\_reference\_fmus.m];), and #strong[SignalConditioning.ssd];, whose connections convert metres to millimetres and apply a linear transformation to a component that declares only the ports it uses (demo #strong[ssp2\_signal\_conditioning.m];).


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Examples

Import a description with a unit conversion and a linear transformation, then simulate it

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
[p, report] = NFlow.ssp.import(f);
{report.message}'
out = sim(p);
[{out.logsout.name}; arrayfun(@(s) s.values(end), out.logsout, 'UniformOutput', false)]
rmdir(d, 's');
``````

Refuse an import that is not exact

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'open.ssd');
txt = ['<ssd:SystemStructureDescription version="1.0" name="open"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="open"><ssd:Connectors>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Real/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
try
  NFlow.ssp.import(f, d, 'Strict', true);
catch e
  disp(e.message)
end
rmdir(d, 's');
``````

Import the SSP 2.0 description shipped with the examples, with its parameter set, and plot the outputs

``````matlab
d = tempname(); mkdir(d);
examples = [modulepath('nflow_fmi', 'root'), '/examples'];
[p, report] = NFlow.ssp.import([examples, '/ReferenceFmus.ssd'], d);
m = jsondecode(fileread(p));
ids = {m.blocks.id}
out = sim(p);
plot(out.tout, [out.vdp_x0, out.ball_h, out.decay_x]);
legend({'Van der Pol x0', 'ball height', 'decay x'});
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export];, #nlink(<nflow_fmi:NFlow.fmi.build>)[NFlow.fmi.build];, #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
