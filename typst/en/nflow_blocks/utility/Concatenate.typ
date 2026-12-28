#import "../nelson_help.typ": *

= Concatenate <nflow_blocks:utility.Concatenate>


#block-icon(image("Concatenate.svg"))

Concatenates input signals along a selected dimension.

== Syntax

- #raw("Block type: Concatenate");

== Description

The #strong[Concatenate]; block joins all input signals along #strong[ConcatenateDimension];. Dimension 1 joins rows, dimension 2 joins columns, and higher values stack along a higher dimension.

 All dimensions other than the concatenation dimension must be compatible.

  #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/Concatenate.cpp", title: "Runtime")

