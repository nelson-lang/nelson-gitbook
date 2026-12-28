# NFlow.fmi.build

Compile the C sources of an FMU for this platform.

## 📝 Syntax

- fmuPath = NFlow.fmi.build(fmuFile)
- fmuPath = NFlow.fmi.build(fmuFile, outFile)
- [fmuPath, built] = NFlow.fmi.build(..., 'OnlyIfMissing', tf)

## 📥 Input argument

- fmuFile - a string scalar or character row vector: the path to a <b>.fmu</b> archive (FMI 2.0 or 3.0).
- outFile - a string scalar or character row vector: the FMU to write. Without it, <b>fmuFile</b> is updated in place.
- 'OnlyIfMissing' - a logical: <b>true</b> leaves an FMU that already holds a binary for this platform as it is (it is only copied to <b>outFile</b>). Default: <b>false</b>.

## 📤 Output argument

- fmuPath - a character row vector: the path of the FMU written.
- built - a logical: <b>true</b> when the sources were compiled.

## 📄 Description


<b>NFlow.fmi.build</b> compiles the C sources shipped in an FMU into a shared library for the current platform, and adds it to the archive under <b>binaries/<platform>/<modelIdentifier></b>. An FMU that ships only its sources can then be simulated by the <b>fmu</b> and <b>fmuMe</b> blocks, <b>NFlow.fmi.coSimulate</b> and <b>NFlow.fmi.modelExchange</b>. 

The source files, preprocessor definitions and include directories are read from <b>sources/buildDescription.xml</b> for FMI 3.0, and from the <b>SourceFiles</b> of the Co-Simulation and Model Exchange interfaces of the model description for FMI 2.0. The FMI headers used for the build are bundled with Nelson. 

The platform folder follows the FMI standard: a platform tuple such as <b>x86\_64-windows</b>, <b>x86\_64-linux</b> or <b>aarch64-windows</b> for FMI 3.0, and <b>win64</b>, <b>linux64</b> or <b>darwin64</b> for FMI 2.0 on x86 platforms. 

A C compiler must be configured (<b>havecompiler</b>, <b>configuremsvc</b> or <b>configuremingw</b>); CMake is used to drive the build. 

<b>NFlow.ssp.import</b> calls <b>NFlow.fmi.build</b> with <b>'OnlyIfMissing'</b> on the component models of an SSP package that have no binary for this platform: the copy of the package next to the model is compiled, the package is left unchanged, and the import report holds an <b>fmuBuilt</b> entry. 

Errors are raised when the FMU is not found (<b>fmuNotFound</b>), declares no source files (<b>noSources</b>), when no compiler is configured (<b>noCompiler</b>) or when the build fails (<b>buildFailed</b>).

## 💡 Examples

An FMU that already holds a binary for this platform is kept as it is.

```matlab
fmu = [modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'];
[p, built] = NFlow.fmi.build(fmu, [tempdir(), '/Dahlquist_copy.fmu'], 'OnlyIfMissing', true)
```
Build an FMU that ships only its sources (needs a C compiler).

```matlab
tree = [tempname(), '_dahlquist'];
unzip([modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'], tree);
rmdir([tree, '/binaries'], 's');
src = [tempdir(), '/DahlquistSources.fmu'];
zip(src, {[tree, '/modelDescription.xml'], [tree, '/sources']}, [tree, '/']);
p = NFlow.fmi.build(src);
r = NFlow.fmi.coSimulate(p, 1, 0.1);
r.outputs(end)
```


## 🔗 See also

[NFlow.fmi.info](../nflow_fmi/NFlow.fmi.info.md), [NFlow.fmi.coSimulate](../nflow_fmi/NFlow.fmi.coSimulate.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.1.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
