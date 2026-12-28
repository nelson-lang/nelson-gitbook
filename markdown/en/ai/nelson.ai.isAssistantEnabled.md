# nelson.ai.isAssistantEnabled

True when the AI assistant UI is enabled.

## 📝 Syntax

- tf = nelson.ai.isAssistantEnabled()

## 📄 Description


<b>nelson.ai.isAssistantEnabled</b> returns <b>true</b> when the AI assistant user interface is enabled for the running session, and <b>false</b> otherwise. 

The assistant panels (the console dock, the editor and notebook helpers, and the NFlow build pane) are hidden by default. They appear only when the environment variable <b>NELSON\_ASSISTANT\_AI</b> is set to <b>1</b> before Nelson starts. 

The <b>nelson.ai.\*</b> functions stay callable from the console and scripts whether or not the user interface is enabled. The Qt, web and NFlow front-ends read the same environment variable, so this function is the scriptable mirror of that gate.

## 💡 Example

Check whether the assistant user interface is enabled.

```matlab

tf = nelson.ai.isAssistantEnabled()

```


## 🔗 See also

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.agent](../ai/nelson.ai.agent.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
