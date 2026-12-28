# nelson.ai.mcp.call

Invoke a Nelson assistant tool in the current session.

## 📝 Syntax

- result = nelson.ai.mcp.call(name)
- result = nelson.ai.mcp.call(name, args)

## 📥 Input argument

- name - string scalar or character vector: the tool name, for example 'evaluate\_nelson\_code'.
- args - scalar struct: the tool arguments, whose fields match the tool input schema.

## 📤 Output argument

- result - scalar struct with fields success, output, error, image, data, and duration.

## 📄 Description


<b>nelson.ai.mcp.call</b> runs one of the Nelson assistant tools directly in the live interpreter, without the stdio transport used by <b>nelson.ai.mcp.server</b>. 

It is the in-process bridge used by assistant loops such as <b>nelson.ai.agent</b>. 

Available tools include evaluate\_nelson\_code, run\_nelson\_file, create\_nelson\_plot, get\_nelson\_workspace, get\_nelson\_help, find\_nelson\_symbol, lint\_nelson\_code, and check\_nelson\_code. See <b>nelson.ai.mcp.info</b> for the full list.

## 💡 Example



```matlab
result = nelson.ai.mcp.call('evaluate_nelson_code', struct('code', 'disp(2 + 3)'));
disp(result.output)

```


## 🔗 See also

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.mcp.info](../ai/nelson.ai.mcp.info.md), [nelson.ai.mcp.server](../ai/nelson.ai.mcp.server.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
