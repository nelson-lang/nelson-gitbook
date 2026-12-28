# NFlow.validate

Check a model against the nflow-3 format.

## 📝 Syntax

- NFlow.validate(model)
- tf = NFlow.validate(model)
- [tf, diagnostics] = NFlow.validate(model)

## 📥 Input argument

- model - a .nflow file, a loaded system (name or handle), or a structure holding a model document.

## 📤 Output argument

- tf - true when the model is a valid nflow-3 document.
- diagnostics - a struct array with the fields <b>path</b> (a JSON pointer to the faulty value, '' for the whole document) and <b>message</b>. Empty for a valid model.

## 📄 Description


<b>NFlow.validate</b> checks a model in three passes: 

- the JSON Schema of the format, <b>resources/schema/nflow-3.schema.json</b> in the <b>nflow\_engine</b> module: known keys only, their types, their allowed values; 
- the structure of every diagram level, which a schema cannot express: block ids unique in their level, wires naming existing blocks and ports, Goto tags used once, From blocks of a subsystem matched by a Goto; 
- the parameters of each block against the kinds its library declares (<b>paramSpecs</b> in the <b>library.json</b> manifest): a choice parameter (<b>enum</b>) takes one of the listed values, a text parameter (<b>string</b>) is text, or also a number when the manifest sets <b>allowNumber</b> (the number of inputs of <b>Sum</b> and <b>Product</b>), a checkbox (<b>boolean</b>) is true or false, 1 or 0, or the text 'on' or 'off', an <b>expression</b> parameter is a number, an array or an expression text. Only the declared parameters of the known block types are checked. 

Without an output argument, the diagnostics are displayed, one per line, as <b>path: message</b>. 

The schema itself checks only the <b>name</b>, <b>Commented</b>, <b>subsystem</b> and <b>Variants</b> parameters; the other block parameters are checked by the third pass.

## 💡 Examples

Check an example model.

```matlab
NFlow.validate([modulepath('nflow_blocks'), '/examples/causal/PID_Demo.nflow'])
```
Diagnostics of an invalid document.

```matlab
d = struct('format', 'nflow-3', 'runtime', '10', 'blocks', {{}}, 'connections', {{}});
[tf, diagnostics] = NFlow.validate(d)
diagnostics(1)
```


## 🔗 See also

[nflow_model_format](../nflow_engine/nflow_model_format.md), [NFlow.validateLibrary](../nflow_engine/NFlow.validateLibrary.md), [load_system](../nflow_engine/load_system.md), [sim](../nflow_engine/sim.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
