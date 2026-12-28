#import "../nelson_help.typ": *

= Changelog <main:CHANGELOG>


All notable changes to this project will be documented in this file.

The format is based on #link("https://keepachangelog.com/en/1.0.0/")[Keep a Changelog];,
and this project adheres to #link("https://semver.org/spec/v2.0.0.html")[Semantic Versioning];.

== 2.0.0 - (2026-12-28)


Nelson 2.0 is a major release with improvements to the language, execution performance, scientific computing, and user interfaces.

This release introduces object-oriented programming, packages, a bytecode engine, and a web version of Nelson. It also introduces NFlow, a block diagram editor for modeling, simulation, and code generation.

=== Added


==== Language


- Bytecode engine: faster execution of loops and recursive functions without changes to existing scripts.
- Object-oriented programming with #raw("classdef");: value and handle classes, inheritance, enumerations, events and listeners, property validation, custom indexing, and save and load support.
- Packages and the #raw("import"); statement.
- Nested functions and local functions in scripts.
- #raw("arguments"); blocks for input validation.
- Direct indexing of function results, such as #raw("f().Field"); and #raw("f()(1)");.

==== Environment


- #raw("license"); supports the #raw("'test'"); and #raw("'checkout'"); options.
- #raw("savepath"); saves the search path for future sessions, and #raw("pathdef"); returns the saved search path.

==== NFlow (1.0.0-beta.1)


- Block diagram editor for continuous, discrete, and physical systems (electrical, mechanical, and thermal).
- Simulation from the editor or from scripts using #raw("sim");, #raw("linmod");, and #raw("trim");.
- Fixed-step and adaptive solvers.
- Code generation for the #raw("ode2");, #raw("ode3");, #raw("ode5");, #raw("ode8");, #raw("ode1be");, and #raw("ode23"); solvers, including simulation steps.
- C and Rust code generation.
- FMI 2.0, FMI 3.0, and SSP import and export.
- FMI 2.0 and FMI 3.0 example FMUs include Windows ARM64 libraries.
- The #raw("nflow-3"); model file format is frozen for this release.

==== Web (preview)


- Web desktop with a Command Window, editor, workspace, and figures.
- The web desktop is available in a browser or through the #raw("nelson-webview"); application.
- WebAssembly build: Nelson runs directly in a browser without installation or a server.

==== Desktop and interactive tools


- Integrated debugger on both Qt and web desktops, with breakpoints, step-by-step execution, and variable inspection.
- Notebooks (#raw(".nlx");) combining code, results, and text.
- Gallery of animated demos.
- Documentation window.
- #raw("more"); displays long output one page at a time in the terminal.

==== Data analysis


- #raw("datetime");, #raw("duration");, and #raw("calendarDuration");, with time zone support and calendar arithmetic.
- #raw("table");, #raw("timetable");, and #raw("timeseries");, with joins, grouping, and missing data handling.
- #raw("categorical"); arrays.
- #raw("containers.Map");.
- Statistics: distribution fitting, regression, hypothesis testing, clustering, and classification.
- 2-D and 3-D image processing.

==== Scientific computing


- #raw("qz");, #raw("ordqz");, #raw("ordschur");, and #raw("ordeig"); compute and reorder Schur and generalized Schur decompositions.
- #raw("decomposition"); factorizes a matrix once to solve several linear systems.
- #raw("dmperm"); returns the Dulmage-Mendelsohn decomposition of a matrix.
- #raw("eigs"); and #raw("svds"); compute a few eigenvalues or singular values of sparse and full matrices.
- #raw("zpk"); models, with several inputs and outputs, and #raw("zpkdata");.
- #raw("dss");, #raw("order");, #raw("isproper");, #raw("nmodels");, #raw("isstable");, and #raw("conj"); for dynamic system models.
- Internal time delays in #raw("ss"); models, for example in a feedback loop with a delay, with #raw("hasdelay");, #raw("hasInternalDelay");, #raw("totaldelay");, #raw("absorbDelay");, #raw("pade");, #raw("getDelayModel");, and #raw("setDelayModel");.
- Arrays of dynamic system models, with #raw("stack"); and #raw("repsys");.
- #raw("allmargin");, the #raw("foh");, #raw("impulse");, #raw("matched");, and #raw("least-squares"); methods of #raw("c2d"); with #raw("c2dOptions");, and the #raw("foh"); and #raw("matched"); methods of #raw("d2c");.
- #raw("frd"); models made of frequency response data, with #raw("frdata");, #raw("interp");, #raw("fselect");, #raw("fdel");, #raw("fcat");, #raw("fnorm");, and #raw("chgFreqUnit");.
- #raw("rss"); and #raw("drss"); create random stable models.
- Ordinary differential equation solvers, including #raw("ode45"); and #raw("ode15s");.
- Delay differential equation solver (#raw("dde23");).
- Boundary value problem solver (#raw("bvp4c");).
- Optimization functions: #raw("fminsearch");, #raw("fmincon");, #raw("fsolve");, #raw("linprog");, and #raw("quadprog");.
- Problem-based optimization.
- Optional GPU computing with #raw("gpuArray"); on Windows, Linux, and macOS, without requiring a proprietary GPU computing stack.
- WebGPU support for #raw("gpuArray");, including:
  - GPU execution of functions using #raw("arrayfun");.
  - Custom WGSL kernels with #raw("parallel.gpu.WGSLKernel");.
  - Mixed-radix FFT.
  - Page-wise operations with #raw("pagefun");.
  - Sparse matrix operations: multiplication, addition, block operations, indexing, and concatenation.
  - Sparse matrix creation using the #raw("'like'"); option.
  - GPU iterative solvers: #raw("pcg");, #raw("bicgstab");, #raw("cgs");, #raw("bicg");, #raw("qmr");, #raw("gmres");, #raw("minres");, #raw("lsqr");, and #raw("lsmr");.

==== Graphics and user interfaces


- Pie, donut, bubble, polar, and box charts, and #raw("heatmap");.
- #raw("isosurface");, annotations, and lighting.
- #raw("uifigure"); components: panels, tabs, grid layouts, sliders, gauges, tables, and trees.
- #raw("getpixelposition"); and #raw("setpixelposition"); to get and set the position of figures, containers, controls, and axes in pixels, regardless of their #raw("Units"); property.

==== Interoperability


- Reading and writing #raw(".xlsx"); files on all platforms.
- Optional NetCDF and Parquet support.
- #raw("readlines"); and #raw("writelines");.
- Partial loading and saving of MAT-files using #raw("matfile");.
- Archive and compression support through #raw("nelson.io.zip");, #raw("nelson.io.zstd");, #raw("nelson.io.gzip");, and #raw("nelson.io.tar");:
  - Reading and writing ZIP and TAR archives.
  - Support for Gzip and Zstandard compression.
  - Direct access to archive entries and compressed data without extracting files.
  - File identifiers with #raw("fopen"); for archive entries and compressed data.
  - Password-protected ZIP archives with WinZip AES and traditional encryption.
  - HTTP and HTTPS sources.
- Python package to control Nelson from Python, with NumPy and pandas data conversion.
- #raw("nelson.os.Process"); to run external programs with non-blocking standard input and output.
- Optional #raw("compiler"); module to build standalone applications and installers from #raw(".m"); files.

==== Artificial Intelligence


- AI tools available under the #raw("nelson.ai"); namespace:
  - #raw("nelson.ai.ask");, #raw("nelson.ai.options");, and #raw("nelson.ai.models");: support for Ollama, OpenAI-compatible APIs, and Codex CLI.
  - #raw("nelson.ai.agent");: agent execution loop.
  - #raw("nelson.ai.skills");: skill management.
  - #raw("nelson.ai.mcp.server");, #raw("nelson.ai.mcp.info");, and #raw("nelson.ai.mcp.call");: Model Context Protocol (MCP) server and in-process tools.
  - #raw("nelson.ai.acp.connect");, #raw("nelson.ai.acp.prompt");, and #raw("nelson.ai.acp.close");: Agent Client Protocol (ACP) client using #raw("nelson.os.Process");.

==== Developer tools


- Static code analysis with #raw("checkcode"); and #raw("nelson-lint");.
- Language Server Protocol (LSP) support with #raw("nelson-lsp");.
- Test reports with #raw("nelson.unittest"); in HTML, JSON, JUnit XML, and TAP13 formats.
- #raw("nmm");: dependency resolution, lockfiles, and package publishing.

=== Changed


==== Breaking changes


- The #raw("end"); keyword is required to close blocks.
- A function file must have the same name as its main function. A mismatch now raises an error.
- #raw("isapprox"); now performs element-wise comparisons and accepts a tolerance level or the #raw("AbsoluteTolerance"); and #raw("RelativeTolerance"); options. The previous behavior is available through #raw("isapproxnorm");.
- Deleting elements by assignment depends on what is written on the right side:
  - #raw("A(i) = []"); deletes. An empty variable (#raw("e = []; A(i) = e");) raises an error instead. This applies to all array types, including #raw("table");, #raw("dictionary");, #raw("categorical");, and #raw("gpuArray");.
  - #raw("A(i) = []"); also works on #raw("tf"); and #raw("ss"); models, and on #raw("MException"); arrays.
  - #raw("A(i) = ''"); also deletes in numeric, cell, structure, object, #raw("MException");, and #raw("gpuArray"); arrays. Elsewhere #raw("''"); is a value: #raw("\"\""); in a string array, #raw("NaN"); in a #raw("duration"); array, an error for a table variable or a numeric #raw("dictionary");.
- #raw("tf"); and #raw("ss"); models:
  - Channel and state names and units are a column with one text per channel, empty when not set. #raw("Notes");, #raw("InputGroup");, #raw("OutputGroup");, and delays have a fixed type and size.
  - Combining models keeps a name, unit, or group only when both models agree. #raw("UserData"); and #raw("Name"); are no longer copied, and different time units raise an error.
  - #raw("tfdata"); returns cell arrays. #raw("tfdata(sys, 'v')"); returns vectors for a model with one input and one output.
  - Time delays are used by #raw("evalfr");, #raw("freqresp");, and the display, which has a new layout.
  - #raw("tf"); coefficients of different lengths are completed at the end when the variable is #raw("z^-1"); or #raw("q^-1");.
  - #raw("c2d"); and #raw("d2c"); scale the states differently with the #raw("tustin"); and #raw("prewarp"); methods. The response of the model is the same.
  - The discrete-time #raw("impulse"); response is divided by the sample time.
  - #raw("bode"); and #raw("bodeplot"); return the gain as an absolute value instead of decibels.
  - #raw("size(sys, 3)"); is a number of models. Use #raw("order"); to get the number of states of an #raw("ss"); model.
- A character assigned to a numeric #raw("dictionary"); is stored as its code: #raw("d(key) = '5'"); stores 53, #raw("d(key) = \"5\""); stores 5.

==== Language


- A function file on the path always takes precedence over a built-in function with the same name.
- A variable cleared after a #raw("global"); declaration is local again: the next assignment no longer changes the global variable.
- #raw("clear"); accepts wildcards and package functions (#raw("clear +pkg/name");), and ignores a name that matches nothing.
- A function file with a syntax error raises an error only when the function is called.
- #raw("{"); and #raw("["); followed only by new lines before the closing bracket give an empty cell or matrix.
- #raw("A(i, []) = B"); with an empty variable #raw("B"); leaves #raw("A"); unchanged instead of raising an error. #raw("A(i, []) = []"); still raises an error.
- #raw("clear global"); also removes the link of the current workspace: the next assignment creates a local variable.
- #raw("isglobal"); returns true only for a variable declared global in the current workspace.
- #raw("ismethod"); supports the classes defined by an #raw("@class"); folder and returns #raw("false"); for values without methods.
- Single quotes group the text of a command argument: #raw("cd 'my folder'"); works. An unterminated quote raises an error.
- #raw("subsasgn"); accepts several indexing steps, as in #raw("subsasgn(A, substruct('.', 'x', '()', {2}), 5)");.
- #raw("T.Var = value"); accepts a value with another number of columns than the existing table variable.

==== Environment


- #raw("system"); displays the command output when at most one output is requested.
- #raw("diary(filename)"); starts recording and no longer deletes an existing file.
- On Windows, #raw("which"); returns paths with the #raw("\\"); separator.
- #raw("exist"); finds a file on the path when its extension is given, as in #raw("exist('cos.m')");, and returns 7 for a directory with the #raw("'file'"); category.

==== Performance and numerical computing


- Improved performance of linear algebra operations (#raw("\\");, #raw("/");, #raw("lu");, #raw("det");, and #raw("chol");).
- More consistent handling of #raw("NaN");, #raw("Inf");, and edge cases in linear algebra operations.
- Consistent results across platforms for small matrices.
- Added the #raw("'like'"); option to existing functions, including #raw("eps");, #raw("realmax");, and #raw("intmax");.
- #raw("interp1"); supports unsorted sample points.
- #raw("ishermitian"); supports real and complex sparse matrices.
- #raw("issymmetric"); supports sparse matrices. The tolerance-based syntax #raw("issymmetric(A, tol)"); checks the difference between #raw("A(i, j)"); and #raw("A(j, i)"); in both directions.
- #raw("eig"); with one output returns the correct eigenvalues of complex Hermitian matrices.
- #raw("rand"); accepts the older #raw("'state'");, #raw("'seed'");, and #raw("'twister'"); syntaxes, and #raw("randn"); the #raw("'state'"); and #raw("'seed'"); ones, to set, read, and restore the generator state. They use the older generators, and #raw("rand"); and #raw("randn"); then have separate states until #raw("rng('default')"); or #raw("rng(seed, generator)"); is called.
- #raw("rem"); and #raw("mod"); accept sparse arrays.
- #raw("^"); and #raw(".^"); accept a sparse exponent with a full base and return a full result. A negative sparse base with a non-integer exponent gives a complex result instead of #raw("NaN");.
- #raw("isequal");, #raw("isequaln");, and #raw("isequalto"); ignore the zeros stored in sparse matrices.

==== File management


- Added support for #raw("save -struct");.
- #raw("filewrite"); is approximately 6 times faster when writing large text files.
- #raw("sscanf"); and #raw("fscanf"); stop at the first item that does not match the format: #raw("sscanf('1.2.3', '%d.%d')"); returns #raw("[1; 2]");.
- On Windows, #raw("mfilename"); and #raw("nfilename"); return full paths with the #raw("\\"); separator, as returned by #raw("filesep");.
- #raw("load"); reads sparse matrices saved with more allocated elements than stored elements.

==== MEX files


- Fixed sparse matrices passed to MEX functions: #raw("mxGetJc"); now includes its last element (the number of nonzero elements), and a returned sparse matrix with fewer elements than its #raw("nzmax"); keeps its values. The zeros stored in a returned sparse matrix are kept.
- #raw("mex"); supports #raw("-L");, #raw("-outdir");, #raw("-largeArrayDims");, and #raw("-lmwblas"); (BLAS library of Nelson, declared in #raw("blas.h");). #raw("CFLAGS="); no longer raises an error.
- #raw("mex.h"); includes #raw("stdio.h"); and #raw("stdlib.h");.
- #raw("mxGetN"); returns the product of all dimensions after the first one, #raw("mxGetClassName"); returns #raw("double"); or #raw("logical"); for sparse matrices, #raw("mxIsClass"); recognizes function handles, and #raw("mxGetElementSize"); counts both parts of interleaved complex values.
- MEX functions built with #raw("-R2018a"); receive full complex arrays with interleaved values, and #raw("mxGetPr"); works on real arrays.
- #raw("mxGetField"); and #raw("mxGetFieldByNumber"); return the stored value instead of a copy: changes made in place are kept. They return #raw("NULL"); for a field that was never set, including in elements added by an assignment such as #raw("s(3).y = 2");.
- #raw("mxGetProperty"); and #raw("mxSetProperty"); support Nelson objects, such as the #raw("identifier"); of an #raw("MException");.
- Function handles, #raw("datetime");, #raw("MException");, and other objects are no longer seen as structures (except objects of old-style classes, which have fields): #raw("mxGetClassID"); returns #raw("mxFUNCTION_CLASS");, #raw("mxOBJECT_CLASS");, or #raw("mxOPAQUE_CLASS");.
- An error in the function called by #raw("mexCallMATLAB"); stops the MEX function and keeps its identifier. After #raw("mexSetTrapFlag(1)");, #raw("mexCallMATLAB"); returns 1 instead.
- #raw("mexGetVariable");, #raw("mexGetVariablePtr");, and #raw("mexPutVariable"); use the workspace of the calling function for #raw("caller");, and support global variables.
- Added #raw("mat.h"); to read and write #raw(".mat"); files from MEX functions (#raw("matOpen");, #raw("matGetVariable");, #raw("matPutVariable");, and others).
- Added #raw("lapack.h"); and #raw("-lmwlapack"); to call more than 900 LAPACK functions with 64-bit integers.
- Added #raw("mexSetTrapFlag");, #raw("mexGet");, #raw("mexSet");, #raw("mexIsGlobal");, #raw("mxIsFromGlobalWS");, #raw("mxCreateSharedDataCopy");, #raw("mxUnshareArray");, and other older functions.
- An error in the code run by #raw("mexEvalString"); is displayed and makes it return 1 instead of stopping the MEX function.

==== Graphics and user interfaces


- #raw("plot");, #raw("surf");, #raw("patch");, and #raw("text"); support #raw("hgtransform"); objects as parents.
- #raw("patch"); no longer changes manually defined axes limits (#raw("XLim");, #raw("YLim");, and #raw("ZLim");).
- #raw("xlim");, #raw("ylim");, and #raw("zlim"); accept and return #raw("datetime"); limits on datetime axes.
- #raw("image");, #raw("imagesc");, and #raw("imshow"); set manual axes limits to the image boundaries and leave axes unchanged when #raw("hold"); is enabled.
- The #raw("'characters'"); unit for figures, axes, and UI components now uses a 7 by 15 point cell.
- #raw("Position");, #raw("InnerPosition");, and #raw("OuterPosition"); properties of figures, axes, charts, layouts, legends, colorbars, #raw("uicontrol");, and UI components require four finite numeric values with non-negative width and height. The same validation applies to the #raw("Position"); property of #raw("rectangle");.
- #raw("line"); and #raw("hggroup"); no longer create an axes in the current figure when a parent is explicitly specified.
- #raw("drawnow");, #raw("pause");, #raw("figure");, #raw("waitfor");, and the command prompt now process all pending graphics and timer callbacks instead of one callback per call.

=== Deprecated


- The Qt desktop, the #raw("qml_engine"); module, and all Qt dependencies will be removed in Nelson 2.1.0. The Qt desktop will be replaced by the webview-based desktop.

=== Removed


- COM support on Windows (#raw("com_engine"); module, available as an external module). Excel files are now handled by the native #raw(".xlsx"); functions.
- Nelson in the cloud (#raw("sio_client"); module), replaced by the web desktop and the WebAssembly build.
- Gateway generator (#raw("nig"); module, replaced by the external module #raw("ngen");).
- Chocolatey and Scoop packaging scripts have been moved to a separate repository.

=== Acknowledgements


Special thanks to Serge Steer, Ramine Nikoukhah, Yann Debray, and Sylvain Corlay for their work and ideas, which have helped shape Nelson 2.0.0.

== Previous changelog


#nlink(<main:CHANGELOG-1.x.x>)[Changelog v1.x.x];

#nlink(<main:CHANGELOG-0.7.x>)[Changelog v0.7.x];

#nlink(<main:CHANGELOG-0.6.x>)[Changelog v0.6.x];

#nlink(<main:CHANGELOG-0.5.x>)[Changelog v0.5.x];

#nlink(<main:CHANGELOG-0.4.x>)[Changelog v0.4.x];

#nlink(<main:CHANGELOG-0.3.x>)[Changelog v0.3.x];

#nlink(<main:CHANGELOG-0.2.x>)[Changelog v0.2.x];

#nlink(<main:CHANGELOG-0.1.x>)[Changelog v0.1.x];
