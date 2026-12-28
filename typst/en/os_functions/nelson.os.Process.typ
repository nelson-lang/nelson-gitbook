#import "nelson_help.typ": *

= nelson.os.Process <os_functions:nelson.os.Process>

Run an external program and stream its standard input and output.

== Syntax

- #raw("p = nelson.os.Process(command)");
- #raw("p = nelson.os.Process(command, arg1, ..., argN)");

== Input argument

/ command: string scalar or character vector: the program to start.
/ arg1, ..., argN: string scalars or character vectors: command-line arguments passed to the program.

== Output argument

/ p: process object.

== Description

#strong[nelson.os.Process]; starts an external program and returns an object that streams its standard input and output without blocking the interpreter.

 The program runs in the background. Its output is buffered as it arrives and is read on demand; input is written to the program at any time.

 A real program is launched directly on every platform, with no shell: on Windows the command is resolved against the PATH and PATHEXT (a .bat or .cmd script is run through the command shell automatically).

 This feature is not available in the WebAssembly build.

 Properties (read with dot notation, for example #strong[p.Running];):

 #strong[Command];: the program that was started.

 #strong[Arguments];: the command-line arguments, as a cell array.

 #strong[WorkingDirectory];: the working directory of the program.

 #strong[ProcessId];: the operating-system process identifier.

 #strong[Running];: true while the program is still running.

 #strong[ExitCode];: the exit code once the program has finished, otherwise empty.

 #strong[BytesAvailable];: the number of output bytes buffered and ready to read.

 Methods (called with dot notation, for example #strong[p.read()];):

 #strong[write(data)];: send bytes to the program standard input, from a character vector, string scalar, or uint8 vector.

 #strong[read()];: read and return all buffered standard output as a character vector.

 #strong[readline()];: read and return the next complete output line, or an empty character vector when no line is ready.

 #strong[stderr()];: read and return all buffered standard error as a character vector.

 #strong[close()];: close the standard input, signalling end of input to the program.

 #strong[wait(timeout)];: block until the program exits or the timeout in seconds elapses; a negative or omitted timeout waits forever.

 #strong[terminate()];: stop the program and its child processes.

 Use #strong[delete(p)]; to terminate the program and release the object.


== Example

Start a program, read its output, then release the object.

``````matlab
% a real program is launched directly on every platform
p = nelson.os.Process('git', 'status');
p.wait(10);
disp(p.read());
disp(p.ExitCode);
delete(p);

``````


== See also

#nlink(<os_functions:system>)[system];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
