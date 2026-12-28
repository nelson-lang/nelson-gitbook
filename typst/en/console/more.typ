#import "nelson_help.typ": *

= more <console:more>

Display long output one page at a time.

== Syntax

- #raw("more on");
- #raw("more off");
- #raw("more(n)");
- #raw("more");

== Input argument

/ n: a positive integer: number of lines per page

== Description

#strong[more on]; displays output one page at a time in an interactive terminal. The page follows the height of the terminal.

 #strong[more off]; displays output without interruption. This is the default.

 #strong[more(n)]; enables paging with #strong[n]; lines per page.

 #strong[more]; without argument switches between the two states.

 When a page is full, Nelson displays #strong[-- more --]; and waits for a key:

 

- Enter: display the next line
- q: skip the output until the next prompt
- Ctrl+C: skip the output and interrupt the execution
- any other key: display the next page Paging has no effect when the input or the output is redirected, or in the graphical interface, where the output can be scrolled. Error messages are never paged.


== Example

Display a long vector by pages of 10 lines

``````matlab
more(10)
disp((1:30)')
more off
``````


== See also

#nlink(<console:terminal_size>)[terminal\_size];, #nlink(<console:clc>)[clc];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
