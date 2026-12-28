# nelson.os.Process

Run an external program and stream its standard input and output.

## 📝 Syntax

- p = nelson.os.Process(command)
- p = nelson.os.Process(command, arg1, ..., argN)

## 📥 Input argument

- command - string scalar or character vector: the program to start.
- arg1, ..., argN - string scalars or character vectors: command-line arguments passed to the program.

## 📤 Output argument

- p - process object.

## 📄 Description


<b>nelson.os.Process</b> starts an external program and returns an object that streams its standard input and output without blocking the interpreter. 

The program runs in the background. Its output is buffered as it arrives and is read on demand; input is written to the program at any time. 

A real program is launched directly on every platform, with no shell: on Windows the command is resolved against the PATH and PATHEXT (a .bat or .cmd script is run through the command shell automatically). 

This feature is not available in the WebAssembly build. 

Properties (read with dot notation, for example <b>p.Running</b>): 

<b>Command</b>: the program that was started. 

<b>Arguments</b>: the command-line arguments, as a cell array. 

<b>WorkingDirectory</b>: the working directory of the program. 

<b>ProcessId</b>: the operating-system process identifier. 

<b>Running</b>: true while the program is still running. 

<b>ExitCode</b>: the exit code once the program has finished, otherwise empty. 

<b>BytesAvailable</b>: the number of output bytes buffered and ready to read. 

Methods (called with dot notation, for example <b>p.read()</b>): 

<b>write(data)</b>: send bytes to the program standard input, from a character vector, string scalar, or uint8 vector. 

<b>read()</b>: read and return all buffered standard output as a character vector. 

<b>readline()</b>: read and return the next complete output line, or an empty character vector when no line is ready. 

<b>stderr()</b>: read and return all buffered standard error as a character vector. 

<b>close()</b>: close the standard input, signalling end of input to the program. 

<b>wait(timeout)</b>: block until the program exits or the timeout in seconds elapses; a negative or omitted timeout waits forever. 

<b>terminate()</b>: stop the program and its child processes. 

Use <b>delete(p)</b> to terminate the program and release the object.

## 💡 Example

Start a program, read its output, then release the object.

```matlab
% a real program is launched directly on every platform
p = nelson.os.Process('git', 'status');
p.wait(10);
disp(p.read());
disp(p.ExitCode);
delete(p);

```


## 🔗 See also

[system](../os_functions/system.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
