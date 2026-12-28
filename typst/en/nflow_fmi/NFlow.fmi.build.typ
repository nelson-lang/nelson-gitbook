#import "nelson_help.typ": *

= NFlow.fmi.build <nflow_fmi:NFlow.fmi.build>

Compile the C sources of an FMU for this platform.

== Syntax

- #raw("fmuPath = NFlow.fmi.build(fmuFile)");
- #raw("fmuPath = NFlow.fmi.build(fmuFile, outFile)");
- #raw("[fmuPath, built] = NFlow.fmi.build(..., 'OnlyIfMissing', tf)");

== Input argument

/ fmuFile: a string scalar or character row vector: the path to a #strong[.fmu]; archive (FMI 2.0 or 3.0).
/ outFile: a string scalar or character row vector: the FMU to write. Without it, #strong[fmuFile]; is updated in place.
/ 'OnlyIfMissing': a logical: #strong[true]; leaves an FMU that already holds a binary for this platform as it is (it is only copied to #strong[outFile];). Default: #strong[false];.

== Output argument

/ fmuPath: a character row vector: the path of the FMU written.
/ built: a logical: #strong[true]; when the sources were compiled.

== Description

#strong[NFlow.fmi.build]; compiles the C sources shipped in an FMU into a shared library for the current platform, and adds it to the archive under #strong[binaries\/\<platform\>\/\<modelIdentifier\>];. An FMU that ships only its sources can then be simulated by the #strong[fmu]; and #strong[fmuMe]; blocks, #strong[NFlow.fmi.coSimulate]; and #strong[NFlow.fmi.modelExchange];.

 The source files, preprocessor definitions and include directories are read from #strong[sources\/buildDescription.xml]; for FMI 3.0, and from the #strong[SourceFiles]; of the Co-Simulation and Model Exchange interfaces of the model description for FMI 2.0. The FMI headers used for the build are bundled with Nelson.

 The platform folder follows the FMI standard: a platform tuple such as #strong[x86\_64-windows];, #strong[x86\_64-linux]; or #strong[aarch64-windows]; for FMI 3.0, and #strong[win64];, #strong[linux64]; or #strong[darwin64]; for FMI 2.0 on x86 platforms.

 A C compiler must be configured (#strong[havecompiler];, #strong[configuremsvc]; or #strong[configuremingw];); CMake is used to drive the build.

 #strong[NFlow.ssp.import]; calls #strong[NFlow.fmi.build]; with #strong['OnlyIfMissing']; on the component models of an SSP package that have no binary for this platform: the copy of the package next to the model is compiled, the package is left unchanged, and the import report holds an #strong[fmuBuilt]; entry.

 Errors are raised when the FMU is not found (#strong[fmuNotFound];), declares no source files (#strong[noSources];), when no compiler is configured (#strong[noCompiler];) or when the build fails (#strong[buildFailed];).


== Examples

An FMU that already holds a binary for this platform is kept as it is.

``````matlab
fmu = [modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'];
[p, built] = NFlow.fmi.build(fmu, [tempdir(), '/Dahlquist_copy.fmu'], 'OnlyIfMissing', true)
``````

Build an FMU that ships only its sources (needs a C compiler).

``````matlab
tree = [tempname(), '_dahlquist'];
unzip([modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'], tree);
rmdir([tree, '/binaries'], 's');
src = [tempdir(), '/DahlquistSources.fmu'];
zip(src, {[tree, '/modelDescription.xml'], [tree, '/sources']}, [tree, '/']);
p = NFlow.fmi.build(src);
r = NFlow.fmi.coSimulate(p, 1, 0.1);
r.outputs(end)
``````


== See also

#nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info];, #nlink(<nflow_fmi:NFlow.fmi.coSimulate>)[NFlow.fmi.coSimulate];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.1.0], [initial version],
)

// Author: Allan CORNET
