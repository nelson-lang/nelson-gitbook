# NFlow.ssp.import

Import an SSP 1.0 or 2.0 package or description as an NFlow model.

## 📝 Syntax

- nflowPath = NFlow.ssp.import(filename)
- nflowPath = NFlow.ssp.import(filename, destination)
- nflowPath = NFlow.ssp.import(filename, destination, name, value, ...)
- [nflowPath, report] = NFlow.ssp.import(...)

## 📥 Input argument

- filename - a string scalar or character vector: an SSP package (<b>.ssp</b>) or a system structure description (<b>.ssd</b>).
- destination - a string scalar or character vector: the folder of the produced model. Default: the folder of <b>filename</b>.
- 'Variant' - the root description of the package to import (default: <b>SystemStructure.ssd</b>).
- 'Strict' - <b>false</b> (default). <b>true</b>: any warning or error of the report raises an error and no model is written.
- 'Implementation' - <b>'CoSimulation'</b> (default) or <b>'ModelExchange'</b>: the FMU interface used for a component that does not choose one.
- 'Name' - the name of the <b>.nflow</b> file (default: the name of <b>filename</b>).
- 'Embedded' - <b>false</b> (default). <b>true</b>: a package written by <b>NFlow.ssp.export</b> whose structure is unchanged gives back the model it was exported from.
- 'AllVariants' - <b>false</b> (default). <b>true</b>: every variant (root .ssd file) of a package becomes a choice of one Variant Subsystem block, the variant read by default being the active choice (label mode). The variants must declare the same inputs and outputs.
- 'ModelReferences' - <b>false</b> (default): a component that is an .ssp package is copied into the model as a subsystem. <b>true</b>: it is imported as its own model file (named after the model and the component) and run by a Model Reference block; the parameter values of the component become its model arguments.

## 📤 Output argument

- nflowPath - a character vector: the full path of the produced <b>.nflow</b> model.
- report - structure array {level, code, message, where}: what was converted (<b>'info'</b>), approximated or not imported (<b>'warning'</b>), and what is missing (<b>'error'</b>). <b>where</b> is the dotted path of the system, element or connector. Without this output, warnings and errors are printed.

## 📄 Description


<b>NFlow.ssp.import</b> converts the system structure of an SSP file into a runnable NFlow model (format <b>nflow-3</b>). 

<b>Systems and ports.</b> The root system becomes the model; each nested system, and each component whose source is another description, becomes a subsystem. The input connectors of a system become Inport blocks and its output connectors Outport blocks, numbered by <b>Port</b> in the order of the connectors and named after them (<b>name</b>), with the data type, dimensions, unit and description of the connector. The outputs of the root system are also logged with To Workspace blocks named after the connector; when the root system has no output, the outputs of its elements are logged instead. 

<b>Components.</b> A component whose source is an FMU (FMI 2.0 or 3.0) becomes an FMU block whose ports are the inputs and outputs of the FMU that the component declares as connectors (all of them when it declares none): an input that it does not declare has no port and keeps its start value; its interface is the one the component declares, else the <b>'Implementation'</b> option, else the one the FMU provides. A Model Exchange component sets the solver of the model to <b>ode45</b>. A Modelica component (type <b>text/x-modelica</b>, with the model named by its <b>path</b> parameter or by the file name) becomes a <b>modelica</b> block with the declared ports and parameter values: the model is compiled to an FMU when the model runs. A component without source, of another type, or whose model is missing becomes an empty subsystem with the declared ports, and is reported. Int64 and UInt64 outputs of a Co-Simulation FMU become exact 64-bit signals (<b>outputDataTypes</b>). A ScheduledExecution component becomes an FMU block with <b>interfaceType</b> <b>'scheduledExecution'</b>; a periodic input clock of an FMU has no port. A component that is an .ssp package is a subsystem, or a Model Reference block with <b>'ModelReferences'</b> (diagnostic <b>ModelReference</b>). 

<b>Parameters.</b> Parameter bindings (inline or in <b>.ssv</b> files, with their <b>.ssm</b> mappings and prefixes) set the parameter values of the FMU blocks; a binding of a system with a <b>prefix</b> such as <b>'Source.'</b> sets only the parameters of the element of that name; a binding of an outer system overrides an inner one. The parameters of the root system become typed model parameters (<b>parameters</b>: name, value, data type, unit and description). A parameter connection copies its value; a parameter that drives a signal becomes a Constant block. A parameter connection between two FMU components (typically from a <b>calculatedParameter</b>) becomes a link of the target block (<b>parameterSources</b>, diagnostic <b>parameterLink</b>): the value is read from the source FMU and set on the target while both are in initialization mode. 

<b>Connections.</b> A linear transformation becomes Gain and Bias blocks, a Boolean, integer or enumeration mapping a lookup table (nearest value, clipped), and the conversion between two units a Unit Conversion block when both units are known to it with the meaning the description gives them, else Gain and Bias blocks; these blocks carry a <b>sspRole</b> parameter. An output connector that nothing drives is set to 0 (<b>'undrivenOutput'</b>), and indexed connections and connections to unknown elements or connectors are not imported and are reported (<b>'invalidConnection'</b>). The report holds a <b>'linearTransformation'</b> or <b>'UnitConversion'</b> entry for each inserted block. 

<b>Signal dictionaries.</b> The entries of a signal dictionary are named signals: a connection to a signal dictionary reference becomes a Goto block, a connection from it a From block, with the tag <b><dictionary>.<entry></b>. An entry of a dictionary defined at an outer level goes through an input or output port of the nested system; an entry that nothing writes is set to 0 and reported. A <b>local</b> connector of a system is a named signal of that system in the same way. 

<b>Model settings.</b> The start and stop times come from the default experiment (0 to 10 s without it). The solver and sample time (and the variable-step settings <b>relTol</b>, <b>absTol</b>, <b>maxStep</b>, <b>minStep</b>, <b>initialStep</b>, <b>zeroCrossControl</b>) are those written by NFlow in an <b>org.nelson.nflow</b> annotation, else a discrete solver with a 0.01 s sample time; the same annotation carries the iterative coupling settings (<b>iterativeCoupling</b>, <b>couplingMethod</b>, <b>couplingMaxIter</b>, <b>couplingTol</b>), and the sample time of an FMU block is read from the <b>org.nelson.nflow</b> annotation of its component. When FMU components form an algebraic loop and no coupling setting is given, iterative coupling is turned on and reported. The model metadata (<b>metadata.ssp</b>) records the source file, its version, the variant and the name of each imported SSP element. 

The files of a package are copied to the folder <b><name>\_resources</b> next to the model, and the FMU blocks refer to them there; the components of a description are used in place. A component model of a package that ships C sources but no binary for this platform is compiled in that copy with <b>NFlow.fmi.build</b>, and the report holds an <b>'fmuBuilt'</b> entry; when it cannot be compiled, a <b>'fmuBuildFailed'</b> warning is given. 

<b>Embedded model.</b> With <b>'Embedded'</b> set to <b>true</b>, a package that holds a model under <b>extra/org.nelson.nflow/</b> gives back that model when the signature recorded in its <b>manifest.json</b> matches the structure of the package; the report then holds an <b>'embeddedModel'</b> entry. Otherwise the description is imported and the report holds an <b>'embeddedModelOutdated'</b> entry. 

<b>Example files.</b> The <b>examples</b> folder of the <b>nflow\_fmi</b> module holds two SSP 2.0 descriptions that import and simulate: <b>ReferenceFmus.ssd</b>, three FMI 3.0 components whose parameter values come from <b>ReferenceFmus.ssv</b> (demo <b>ssp2\_reference\_fmus.m</b>), and <b>SignalConditioning.ssd</b>, whose connections convert metres to millimetres and apply a linear transformation to a component that declares only the ports it uses (demo <b>ssp2\_signal\_conditioning.m</b>).

## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Examples

Import a description with a unit conversion and a linear transformation, then simulate it

```matlab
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
```
Refuse an import that is not exact

```matlab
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
```
Import the SSP 2.0 description shipped with the examples, with its parameter set, and plot the outputs

```matlab
d = tempname(); mkdir(d);
examples = [modulepath('nflow_fmi', 'root'), '/examples'];
[p, report] = NFlow.ssp.import([examples, '/ReferenceFmus.ssd'], d);
m = jsondecode(fileread(p));
ids = {m.blocks.id}
out = sim(p);
plot(out.tout, [out.vdp_x0, out.ball_h, out.decay_x]);
legend({'Van der Pol x0', 'ball height', 'decay x'});
```


## 🔗 See also

[NFlow.ssp.export](../nflow_ssp/NFlow.ssp.export.md), [NFlow.fmi.build](../nflow_fmi/NFlow.fmi.build.md), [NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md), [sim](../nflow_engine/sim.md), [NFlow.ssp.info](../nflow_ssp/NFlow.ssp.info.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
