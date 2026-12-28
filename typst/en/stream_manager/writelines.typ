#import "nelson_help.typ": *

= writelines <stream_manager:writelines>

Write lines of text to a file.

== Syntax

- #raw("writelines(lines, filename)");
- #raw("writelines(lines, filename, Name, Value)");

== Input argument

/ lines: a character vector, a string array or a cell array of character vectors: lines to write. Arrays are written in column order. A missing string is written as an empty line.
/ filename: a character vector or a string scalar: name of the file to write.
/ LineEnding: a nonempty character vector or string scalar: text written between the lines. Default: '\\r\\n' on Windows, '\\n' on other platforms. Escape sequences \\n, \\r, \\t, \\b, \\f, \\v and \\\\ are interpreted.
/ Encoding: a character vector or a string scalar: encoding of the file. Default: 'UTF-8', written without byte order mark. A character that the encoding cannot represent is written as the substitute character (0x1A).
/ WriteMode: 'overwrite' (default) or 'append': replace the file content or add the lines at the end of the file.
/ TrailingLineEndingRule: 'auto' (default), 'always' or 'never': whether a line ending is written after the last line.

== Description

#strong[writelines(lines, filename)]; writes the elements of #strong[lines]; to the file #strong[filename];, one per line. The text is written as is: line endings inside an element are not converted and escape sequences are not interpreted.

 With 'auto', a line ending is added after the last line when this line is not empty and does not already end with #strong[LineEnding];. A final empty element already ends the text, so no line ending is added after it, except when it is the only element. Without any line, 'auto' and 'always' write a single line ending and 'never' writes nothing.

 With #strong[WriteMode]; set to 'append', a missing file is created. When the file is not empty and does not end with #strong[LineEnding];, a line ending is written first so that the new lines start on a new line.

 Names and values of the options are case-insensitive and may be shortened when the prefix is unique.


== Example

Write lines and read them back.

``````matlab
filename = [tempdir(), 'example_writelines.txt'];
writelines(["Paris"; "Berlin"; "Rome"], filename);
S = readlines(filename)
writelines("Madrid", filename, 'WriteMode', 'append');
S = readlines(filename, 'EmptyLineRule', 'skip')
writelines({'a', 'b', 'c'}, filename, 'LineEnding', ';', 'TrailingLineEndingRule', 'never');
txt = fileread(filename)
``````


== See also

#nlink(<stream_manager:readlines>)[readlines];, #nlink(<stream_manager:filewrite>)[filewrite];, #nlink(<stream_manager:fprintf>)[fprintf];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
