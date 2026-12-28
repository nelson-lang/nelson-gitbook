#import "nelson_help.typ": *

= NFlow.ssp.compose <nflow_ssp:NFlow.ssp.compose>

Compose NFlow models into an SSP package.

== Syntax

- #raw("sspPath = NFlow.ssp.compose(sspFile, components)");
- #raw("sspPath = NFlow.ssp.compose(sspFile, components, connections)");

== Input argument

/ sspFile: character vector: path of the SSP package (#strong[.ssp];) to write. Its name is the name of the system.
/ components: struct array with fields #strong[name]; (component name) and #strong[model]; (path to the #strong[.nflow]; model of the component).
/ connections: struct array with fields #strong[startElement];, #strong[startConnector];, #strong[endElement]; and #strong[endConnector];. The connectors are the port names of the models (the names of their Inport and Outport blocks); an empty #strong[startElement]; names an input of the composition, an empty #strong[endElement]; an output. Default: no connection.

== Output argument

/ sspPath: character vector: path of the written package.

== Description

#strong[NFlow.ssp.compose]; exports each component model to an FMI 3.0 FMU with #strong[NFlow.exportfmu];, wires the FMU blocks as the connections say (the connectors of the composition become Inport and Outport blocks) and writes the resulting diagram as an SSP 2.0 package with #strong[NFlow.ssp.export];. The package holds the FMUs, so it runs without the models.

 An unknown component or connector in a connection is an error.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Example

Two copies of a gain model in series, imported back and simulated

``````matlab
d = tempname(); mkdir(d);
m = struct('version', '1.0.0', 'format', 'nflow-3', 'name', 'g', ...
  'blocks', {{struct('id', 'u', 'type', 'Inport', 'inputs', 0, 'outputs', 1, ...
    'params', struct('Port', 1)), ...
    struct('id', 'k', 'type', 'Gain', 'inputs', 1, 'outputs', 1, 'params', struct('Gain', 2)), ...
    struct('id', 'y', 'type', 'Outport', 'inputs', 1, 'outputs', 0, ...
    'params', struct('Port', 1))}}, ...
  'connections', {{struct('from', 'u', 'to', 'k', 'fromIndex', 0, 'toIndex', 0), ...
    struct('from', 'k', 'to', 'y', 'fromIndex', 0, 'toIndex', 0)}}, ...
  'sampleTime', 0.01, 'runtime', 1, 'solver', 'discrete');
model = fullfile(d, 'g.nflow');
fid = fopen(model, 'wt'); fwrite(fid, jsonencode(m)); fclose(fid);
components = struct('name', {'A', 'B'}, 'model', {model, model});
connections = struct('startElement', {'', 'A', 'B'}, 'startConnector', {'u', 'y', 'y'}, ...
  'endElement', {'A', 'B', ''}, 'endConnector', {'u', 'u', 'y'});
f = NFlow.ssp.compose(fullfile(d, 'Chain.ssp'), components, connections);
s = NFlow.ssp.info(f);
disp({s.components.name});
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export];, #nlink(<nflow_engine:NFlow.exportfmu>)[NFlow.exportfmu];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
