#import "nelson_help.typ": *

= NFlow.modelica.toFmu <nflow_fmi:NFlow.modelica.toFmu>

Compile a Modelica model to an FMU with OpenModelica.

== Syntax

- #raw("fmu = NFlow.modelica.toFmu(model)");
- #raw("fmu = NFlow.modelica.toFmu(model, modelName)");
- #raw("fmu = NFlow.modelica.toFmu(model, modelName, name, value)");

== Input argument

/ model: a string scalar or character row vector: the path to a #strong[.mo]; file, or inline Modelica source text.
/ modelName: a string: the Modelica class to build. Optional; when omitted it is the #strong[.mo]; base name (file input) or is parsed from the first model \/ block \/ class \/ package declaration (inline source).
/ name, value: option pairs: #strong['FmiVersion']; (#strong['2.0']; default, or #strong['3.0'];), #strong['FmuType']; (#strong['cs']; default Co-Simulation, #strong['me'];, or #strong['me\_cs'];), #strong['Libraries']; (a string or cell of extra #strong[.mo]; files to load before building), #strong['Rebuild']; (#strong[false]; default; #strong[true]; ignores the cache).

== Output argument

/ fmu: the path to the produced #strong[.fmu]; file.

== Description

#strong[NFlow.modelica.toFmu]; compiles a Modelica model to a #strong[Functional Mock-up Unit]; (FMU) using an installed #strong[OpenModelica]; compiler and returns the path to the produced #strong[.fmu];. It is the compilation half of the nflow Modelica bridge: a #strong[modelica]; block calls it so that the resulting FMU can be simulated through nflow's FMI path.

 The result is cached under the temporary directory, keyed by a hash of the source, the model name, the OpenModelica version and the FMU options, so an unchanged model is compiled only once.

 For a Modelica variable to become a usable output port after import, declare it #strong[output]; (for example #strong[output Real vC;];); an ordinary variable is exported with causality #strong[local];.

 Two typed errors can be raised. #strong[Nelson:nflow\_fmi:modelicaUnavailable]; when OpenModelica is missing or cannot export an FMU (the build is blocked) -- a present #strong[omc]; is still unable to export when the FMI runtime #strong[share\/omc\/runtime\/c\/fmi]; is absent from the install; check the installation with #strong[NFlow.modelica.info]; and set it with #strong[NFlow.modelica.configure];. #strong[Nelson:nflow\_fmi:modelicaCompileFailed]; when #strong[omc]; ran but did not produce the FMU; the message carries the OpenModelica diagnostics.


== Examples

Compile an inline first-order model.

``````matlab
src = sprintf('model FO\n  output Real x(start = 1.0);\nequation\n  der(x) = -x;\nend FO;\n');
fmu = NFlow.modelica.toFmu(src);
info = NFlow.fmi.info(fmu)
``````

Compile a model from a .mo file.

``````matlab
moFile = [modulepath('nflow_fmi'), '/examples/modelica/RLC.mo'];
fmu = NFlow.modelica.toFmu(moFile, 'RLC')
``````


== See also

#nlink(<nflow_fmi:NFlow.modelica.info>)[NFlow.modelica.info];, #nlink(<nflow_fmi:NFlow.modelica.configure>)[NFlow.modelica.configure];, #nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
