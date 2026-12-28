#import "nelson_help.typ": *

= switch <interpreter:switch>

switch statement.

== Syntax

- #raw("switch(expression), case test_expression_1, statements, case test_expression_2, statements, otherwise statements, end");

== Description

#strong[switch]; statement is used to selective execute code based on the value of either scalar value or a string.

 #strong[otherwise]; clause is optional.

 A case matches text when both are text with the same characters, and a one-element value when both are equal, compared exactly whatever their classes: #strong[int8(3)]; does not match #strong[3.4];, #strong['a']; matches #strong[97];, NaN matches nothing. A cell case matches when one of its elements matches. Comparing a string with a value that is not text is an error.


== Examples

demo\_switch.m

``````matlab
function c = demo_switch(a)
 switch(a)
    case {'hello', 'world'}
      c = 'message';
    case {'red', 'green', 'blue'}
      c = 'color';
    otherwise
      c = 'not sure';
  end
end

``````

``````matlab
demo_switch('hello')
demo_switch('red')
demo_switch('?')

``````


== See also

#nlink(<interpreter:for>)[for];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [Exact comparison across classes; a string compared with a value that is not text is an error.],
)

// Author: Allan CORNET
