#import "nelson_help.typ": *

= nelson.ai.skills <ai:nelson.ai.skills>

Liste les compétences disponibles de l'assistant.

== Syntaxe

- #raw("result = nelson.ai.skills()");
- #raw("result = nelson.ai.skills(query)");

== Argument d'entrée

/ query: une chaîne de caractères : lorsqu'elle est fournie, seules les compétences dont les déclencheurs ou les mots du nom correspondent au texte sont retournées.

== Argument de sortie

/ result: un tableau de structures, une entrée par compétence, avec les champs #strong[name];, #strong[description];, #strong[triggers];, #strong[path]; et #strong[source];.

== Description

#strong[nelson.ai.skills]; retourne les compétences de l'assistant découvertes depuis trois sources, fusionnées par nom.

 Les sources sont, par priorité croissante : le catalogue intégré fourni avec le module #strong[ai];, un dossier #strong[skills]; dans tout module chargé, et le dossier utilisateur situé sous le répertoire des préférences. Une compétence définie dans une source de priorité supérieure remplace une compétence intégrée ou de module portant le même nom.

 Chaque compétence est un fichier #strong[SKILL.md]; ; ses métadonnées sont lues par #strong[nelson.ai.parseSkill];. Le champ #strong[source]; du résultat indique où la compétence a été trouvée et vaut #strong[builtin];, #strong[module]; ou #strong[user];.

 Lorsqu'une chaîne #strong[query]; est donnée, le résultat ne conserve que les compétences dont les déclencheurs déclarés, ou dont les mots du nom de quatre caractères ou plus, apparaissent dans le texte. C'est ainsi que l'assistant sélectionne les compétences pertinentes pour une requête.

 Les compétences utilisateur sont installées sous le répertoire des préférences et peuvent être gérées avec #strong[nelson.ai.marketplace.install]; et les fonctions associées.


== Exemples

Lister toutes les compétences disponibles.

``````matlab

result = nelson.ai.skills()

``````

Lire le nom et la source de chaque compétence.

``````matlab

result = nelson.ai.skills();
for k = 1:numel(result)
  disp([result(k).name, ' (', result(k).source, ')']);
end

``````

Ne garder que les compétences pertinentes pour une requête.

``````matlab

result = nelson.ai.skills('help me write a unit test')

``````


== Voir aussi

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];, #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
