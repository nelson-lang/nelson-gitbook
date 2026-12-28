#import "nelson_help.typ": *

= license <core:license>

Get license information for Nelson.

== Syntax

- #raw("license");
- #raw("r = license");
- #raw("[r, txt] = license");
- #raw("tf = license('test', feature)");
- #raw("[tf, msg] = license('checkout', feature)");

== Output argument

/ r: a string: minimal string description about license
/ txt: a string: complete license text.
/ tf: 1 if #strong[feature]; is Nelson or a module loaded in this session, 0 otherwise.

== Description

#strong[license]; get license information for Nelson.

 #strong[license('test', feature)]; tells whether a feature is available: #strong[feature]; is #strong['nelson']; or the name of a module. #strong[\[tf, msg\] \= license('checkout', feature)]; does the same and also returns a message when it is not available.


== Example

``````matlab
license()
r = license()
[r,txt] = license()
``````


== See also

#nlink(<core:banner>)[banner];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
