# nelson.ai.acp.permissionMode

Get or set the assistant file-access permission mode.

## 📝 Syntax

- mode = nelson.ai.acp.permissionMode()
- mode = nelson.ai.acp.permissionMode(newMode)

## 📥 Input argument

- newMode - a string: <b>always\_ask</b>, <b>auto</b> or <b>full</b>. An unrecognized value is ignored.

## 📤 Output argument

- mode - a string: the effective permission mode after the call.

## 📄 Description


<b>nelson.ai.acp.permissionMode</b> reads or changes how the assistant's file-access requests are approved. Called with no argument it returns the current mode; called with a mode it sets it and returns the effective value. 

The modes are: 

<b>always\_ask</b>: prompt on every request. This is the default and the safest. 

<b>auto</b>: auto-allow safe requests (read, list, search) and prompt only for risky ones (write, edit, execute, network). 

<b>full</b>: never prompt, allow everything. 

The mode is session-wide and is remembered across restarts in the preferences directory, so it is set once rather than every session. The assistant pane permission selector reads and writes this value.

## 💡 Examples

Read the current permission mode.

```matlab

mode = nelson.ai.acp.permissionMode()

```
Auto-allow safe requests and prompt only for risky ones.

```matlab

nelson.ai.acp.permissionMode('auto')

```


## 🔗 See also

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.skills](../ai/nelson.ai.skills.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
