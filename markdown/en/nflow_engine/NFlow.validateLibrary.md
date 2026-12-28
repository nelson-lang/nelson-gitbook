# NFlow.validateLibrary

Check a block library manifest against the nflow-3 format.

## 📝 Syntax

- NFlow.validateLibrary(library)
- tf = NFlow.validateLibrary(library)
- [tf, diagnostics] = NFlow.validateLibrary(library)

## 📥 Input argument

- library - a <b>library.json</b> file, the folder that holds it, or a structure holding a manifest.

## 📤 Output argument

- tf - true when the manifest is a valid nflow-3 block library.
- diagnostics - a struct array with the fields <b>path</b> (a JSON pointer to the faulty value, '' for the whole manifest) and <b>message</b>. Empty for a valid manifest.

## 📄 Description


<b>NFlow.validateLibrary</b> checks a block library manifest in two passes: 

- the JSON Schema of the format, <b>resources/schema/nflow-3.library.schema.json</b> in the <b>nflow\_engine</b> module: known keys only, their types, their allowed values. A parameter kind (<b>paramSpecs</b>) and a drawing (<b>render</b>) take one of several forms, told apart by their <b>kind</b> or their <b>type</b>: the findings are those of the form the value names; 
- what a schema cannot express: block types unique in the library, port names and physical pin names unique in their block, physical pins exactly on the acausal blocks, and the default value of each parameter (<b>defaultParams</b>) of the kind its <b>paramSpecs</b> declares. 

Without an output argument, the diagnostics are displayed, one per line, as <b>path: message</b>. 

The same check runs when a library is loaded: <b>NFlow.addlibrarypath</b> and the editor do not load a library whose manifest is not valid, and say so with the warning <b>Nelson:nflow\_engine:libraryIgnored</b>, which gives its first problems. Run <b>NFlow.validateLibrary</b> on it to list them all. 

A structure is encoded with <b>jsonencode</b> first: an array of one element is encoded as that element, so check a file to validate a manifest exactly as it is written.

## 💡 Examples

Check a library shipped with NFlow.

```matlab
NFlow.validateLibrary([modulepath('nflow_blocks'), '/libraries/math'])
```
Diagnostics of an invalid manifest.

```matlab
f = [tempname(), '_library.json'];
fid = fopen(f, 'wt');
fwrite(fid, ['{"id": "user.demo", "format": "nflow-3", "blocks": [', ...
  '{"type": "demo", "label": "Demo", "phases": ["OUTPUT", "LATER"], ', ...
  '"paramSpecs": {"Mode": {"kind": "enum"}}}]}']);
fclose(fid);
NFlow.validateLibrary(f)
```


## 🔗 See also

[nflow_library_format](../nflow_engine/nflow_library_format.md), [NFlow.addlibrarypath](../nflow_engine/NFlow.addlibrarypath.md), [NFlow.validate](../nflow_engine/NFlow.validate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
