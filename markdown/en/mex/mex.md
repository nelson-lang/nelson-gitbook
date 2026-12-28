# mex

Build MEX function

## 📝 Syntax

- mex(filenames)
- mex(filenames, option1, ..., optionN)
- mex(api, filenames)
- mex(api, filenames, option1, ..., optionN)
- mex('-output', mexName, filenames)
- mex(api, '-output', mexName, filenames)
- mex(api, '-output', mexName, filenames, option1, ..., optionN)
- mex('-client, 'engine', filenames)
- mex('-client', 'engine', 'filenames', api, option1, ..., optionN)

## 📥 Input argument

- '-client', 'engine' - enable to build C/C++ source files into standalone engine application.
- api - a string: '-R2017b' (separated complex representation) or '-R2018a' (interleaved complex representation).
- filenames - a string or cell of characters: list of files to use. First filename used as mex name.
- mexName - a string: override naming convention.
- option1, ..., optionN - string: compilation or link option.

## 📄 Description


To use mex, C/C++ compiler must be available and configured. See Supported C/C++ compilers section for more information. 

Nelson includes an interface to allow legacy mex-files to be compiled and linked with Nelson. 

A mex file is a type of computer file that provides an interface between Octave or the host numerical environment and functions written in C, C++. 

Nelson also provides its own C++ API to manage internal Nelson objects. 

 

PREDEFINED C MACRO: 

The <b>MX\_IS\_NELSON</b> macro detects whether Nelson is used in C code. 

<b>MX\_HAS\_INTERLEAVED\_COMPLEX</b> macro is defined if C MEX API used is '-R2018a'. 

 

Supported options: compilation or link. 

<b>CFLAGS=</b> 

<b>-D</b> The -D option defines C preprocessor macro. 

<b>-U</b> The -U option undefines C preprocessor macro 

<b>-I</b> Adds pathname to the list of folders to search for #include files. 

<b>-l</b> Links with dynamic object library .lib, .so or .dylib. <b>-lmwblas</b> links with the BLAS library used by Nelson: include blas.h to declare its functions. <b>-lmwlapack</b> gives access to the LAPACK functions declared in lapack.h. <b>-lmat</b> gives access to the functions declared in mat.h, which read and write .mat files. 

In lapack.h, integers have the ptrdiff\_t type and complex arrays are interleaved. The functions of mat.h need the matio module. 

<b>-L</b> Adds a folder to search for the libraries given with -l. 

<b>-outdir</b> The next argument is an existing folder where the MEX file is written. 

<b>-largeArrayDims</b> Accepted for compatibility: 64-bit array dimensions are always used on 64-bit platforms. 

<b>-g</b> Used for debugging (Debug configuration).

## 💡 Example



```matlab

		edit([modulepath('mex', 'tests'), '/test_engine.m'])

```


## 🔗 See also

[Supported C/C++ compilers](../dynamic_link/2_supported_compilers.md), [dlgenerategateway](../dynamic_link/dlgenerategateway.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
