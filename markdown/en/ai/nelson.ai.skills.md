# nelson.ai.skills

List the available assistant skills.

## 📝 Syntax

- result = nelson.ai.skills()
- result = nelson.ai.skills(query)

## 📥 Input argument

- query - a string: when provided, only skills whose triggers or name words match the text are returned.

## 📤 Output argument

- result - a struct array, one entry per skill, with the fields <b>name</b>, <b>description</b>, <b>triggers</b>, <b>path</b> and <b>source</b>.

## 📄 Description


<b>nelson.ai.skills</b> returns the assistant skills discovered from three sources, merged by name. 

The sources are, in increasing precedence: the built-in catalog shipped with the <b>ai</b> module, a <b>skills</b> folder in any loaded module, and the user folder under the preferences directory. A skill defined in a higher-precedence source overrides a built-in or module skill of the same name. 

Each skill is a <b>SKILL.md</b> file; its metadata is read by <b>nelson.ai.parseSkill</b>. The <b>source</b> field of the result reports where the skill was found and is one of <b>builtin</b>, <b>module</b> or <b>user</b>. 

When a <b>query</b> string is given, the result keeps only the skills whose declared triggers, or whose name words of four characters or more, appear in the text. This is how the assistant selects the skills relevant to a request. 

User skills are installed under the preferences directory and can be managed with <b>nelson.ai.marketplace.install</b> and the related functions.

## 💡 Examples

List every available skill.

```matlab

result = nelson.ai.skills()

```
Read the name and source of each skill.

```matlab

result = nelson.ai.skills();
for k = 1:numel(result)
  disp([result(k).name, ' (', result(k).source, ')']);
end

```
Keep only the skills relevant to a request.

```matlab

result = nelson.ai.skills('help me write a unit test')

```


## 🔗 See also

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md), [nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
