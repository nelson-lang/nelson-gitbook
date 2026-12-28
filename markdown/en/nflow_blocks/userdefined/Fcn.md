# Fcn


<p align="center">
<img src="Fcn.svg" width="192"/>
</p>
Evaluates a restricted math expression of u during simulation and in generated code.

## 📝 Syntax

- Block type: Fcn

## 📥 Input argument

- input ports - 1 input port (u, scalar double).

## 📤 Output argument

- output ports - 1 output port (scalar double).

## 📄 Description


Evaluates the math expression <code>Expr</code> with <code>u</code> (block input), <code>t</code> (current time), <code>dt</code> (step) and the diagram variables. The same expression engine drives the simulation and the C/Rust code generation, so simulated and generated behaviors match.  

Supported grammar, the one of every block parameter: constants <code>pi</code>, <code>e</code>, <code>inf</code>, <code>nan</code>, <code>eps</code>, <code>true</code>, <code>false</code>; element-wise functions <code>abs, ceil, floor, round, fix, sign, sqrt, exp, log, log10, log2, acos, asin, atan, cos, cosh, sin, sinh, tan, tanh, sinc</code>; two-argument functions <code>pow, atan2, min, max, mod, rem, hypot</code>; <code>clamp(x, lo, hi)</code>; operators <code>+ - * / \ ^</code> and their element-wise forms <code>.* ./ .\ .^</code>, with the precedence of the standard language (<code>2^3^2</code> is 64, <code>-2^2</code> is -4); comparisons <code>== ~= < <= > >=</code> and logical operators <code>~ & | && ||</code>, which give 1 or 0. 

Array values: matrix literals <code>[1 2; 3 4]</code>, ranges <code>a:b</code> and <code>a:s:b</code>, transpose <code>'</code>, and indexing of the diagram variables <code>K(i)</code>, <code>K(i,j)</code>, <code>K(:,j)</code>, <code>K(end)</code> (linear indexing in column order). A variable used by its bare name keeps its shape. The value of the expression must be a scalar. 

The text is checked strictly: <code>%</code> starts a comment and <code>...</code> continues a line, as in the standard language, and any other character outside the grammar (<code>#</code>, <code>$</code>, a string, <code>=</code>...) is an error that gives its position. Code generation accepts the scalar part of the grammar (no matrix literal, range, indexing or transpose). 

For arbitrary Nelson code (any function, handles), use the <code>nelsonFunction</code> block instead (simulation only). 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Expr</code> | u | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Fcn | 
| Family | User-Defined Function blocks | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Signal data type | double, scalar | 
| Code generation | yes (C and Rust) | 

 

Code generation: supported for C and Rust. 

**Manifest:** `modules/nflow_blocks/libraries/userdefined/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/userdefined/Fcn.cpp`


## 💡 Example

Open the user-defined function demo (Expression + Nelson Function)

```matlab
open_system([modulepath('nflow_blocks'), '/examples/workspace/Nelson_Function_Demo.nflow']);
```


## 🔗 See also

[nelsonFunction](../../nflow_blocks/userdefined/nelsonFunction.md), [Gain](../../nflow_blocks/math/Gain.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version (replaces the former code-generation-only user function block; Fcn also simulates) |
| 2.0.0   | strict expressions (an unknown character is an error); matrix literals, ranges, indexing, transpose, comparisons and logical operators; % starts a comment |

<!--
## 👤 Author

Allan CORNET
-->
