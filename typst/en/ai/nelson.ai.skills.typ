#import "nelson_help.typ": *

= nelson.ai.skills <ai:nelson.ai.skills>

List the available assistant skills.

== Syntax

- #raw("result = nelson.ai.skills()");
- #raw("result = nelson.ai.skills(query)");

== Input argument

/ query: a string: when provided, only skills whose triggers or name words match the text are returned.

== Output argument

/ result: a struct array, one entry per skill, with the fields #strong[name];, #strong[description];, #strong[triggers];, #strong[path]; and #strong[source];.

== Description

#strong[nelson.ai.skills]; returns the assistant skills discovered from three sources, merged by name.

 The sources are, in increasing precedence: the built-in catalog shipped with the #strong[ai]; module, a #strong[skills]; folder in any loaded module, and the user folder under the preferences directory. A skill defined in a higher-precedence source overrides a built-in or module skill of the same name.

 Each skill is a #strong[SKILL.md]; file; its metadata is read by #strong[nelson.ai.parseSkill];. The #strong[source]; field of the result reports where the skill was found and is one of #strong[builtin];, #strong[module]; or #strong[user];.

 When a #strong[query]; string is given, the result keeps only the skills whose declared triggers, or whose name words of four characters or more, appear in the text. This is how the assistant selects the skills relevant to a request.

 User skills are installed under the preferences directory and can be managed with #strong[nelson.ai.marketplace.install]; and the related functions.


== Examples

List every available skill.

``````matlab

result = nelson.ai.skills()

``````

Read the name and source of each skill.

``````matlab

result = nelson.ai.skills();
for k = 1:numel(result)
  disp([result(k).name, ' (', result(k).source, ')']);
end

``````

Keep only the skills relevant to a request.

``````matlab

result = nelson.ai.skills('help me write a unit test')

``````


== See also

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];, #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
