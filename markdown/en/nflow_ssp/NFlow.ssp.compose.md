# NFlow.ssp.compose

Compose NFlow models into an SSP package.

## 📝 Syntax

- sspPath = NFlow.ssp.compose(sspFile, components)
- sspPath = NFlow.ssp.compose(sspFile, components, connections)

## 📥 Input argument

- sspFile - character vector: path of the SSP package (<b>.ssp</b>) to write. Its name is the name of the system.
- components - struct array with fields <b>name</b> (component name) and <b>model</b> (path to the <b>.nflow</b> model of the component).
- connections - struct array with fields <b>startElement</b>, <b>startConnector</b>, <b>endElement</b> and <b>endConnector</b>. The connectors are the port names of the models (the names of their Inport and Outport blocks); an empty <b>startElement</b> names an input of the composition, an empty <b>endElement</b> an output. Default: no connection.

## 📤 Output argument

- sspPath - character vector: path of the written package.

## 📄 Description


<b>NFlow.ssp.compose</b> exports each component model to an FMI 3.0 FMU with <b>NFlow.exportfmu</b>, wires the FMU blocks as the connections say (the connectors of the composition become Inport and Outport blocks) and writes the resulting diagram as an SSP 2.0 package with <b>NFlow.ssp.export</b>. The package holds the FMUs, so it runs without the models. 

An unknown component or connector in a connection is an error.

## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Example

Two copies of a gain model in series, imported back and simulated

```matlab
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
```


## 🔗 See also

[NFlow.ssp.export](../nflow_ssp/NFlow.ssp.export.md), [NFlow.exportfmu](../nflow_engine/NFlow.exportfmu.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
