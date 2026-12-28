# nelson.ai.skills

Liste les compétences disponibles de l'assistant.

## 📝 Syntaxe

- result = nelson.ai.skills()
- result = nelson.ai.skills(query)

## 📥 Argument d'entrée

- query - une chaîne de caractères : lorsqu'elle est fournie, seules les compétences dont les déclencheurs ou les mots du nom correspondent au texte sont retournées.

## 📤 Argument de sortie

- result - un tableau de structures, une entrée par compétence, avec les champs <b>name</b>, <b>description</b>, <b>triggers</b>, <b>path</b> et <b>source</b>.

## 📄 Description


<b>nelson.ai.skills</b> retourne les compétences de l'assistant découvertes depuis trois sources, fusionnées par nom. 

Les sources sont, par priorité croissante : le catalogue intégré fourni avec le module <b>ai</b>, un dossier <b>skills</b> dans tout module chargé, et le dossier utilisateur situé sous le répertoire des préférences. Une compétence définie dans une source de priorité supérieure remplace une compétence intégrée ou de module portant le même nom. 

Chaque compétence est un fichier <b>SKILL.md</b> ; ses métadonnées sont lues par <b>nelson.ai.parseSkill</b>. Le champ <b>source</b> du résultat indique où la compétence a été trouvée et vaut <b>builtin</b>, <b>module</b> ou <b>user</b>. 

Lorsqu'une chaîne <b>query</b> est donnée, le résultat ne conserve que les compétences dont les déclencheurs déclarés, ou dont les mots du nom de quatre caractères ou plus, apparaissent dans le texte. C'est ainsi que l'assistant sélectionne les compétences pertinentes pour une requête. 

Les compétences utilisateur sont installées sous le répertoire des préférences et peuvent être gérées avec <b>nelson.ai.marketplace.install</b> et les fonctions associées.

## 💡 Exemples

Lister toutes les compétences disponibles.

```matlab

result = nelson.ai.skills()

```
Lire le nom et la source de chaque compétence.

```matlab

result = nelson.ai.skills();
for k = 1:numel(result)
  disp([result(k).name, ' (', result(k).source, ')']);
end

```
Ne garder que les compétences pertinentes pour une requête.

```matlab

result = nelson.ai.skills('help me write a unit test')

```


## 🔗 Voir aussi

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md), [nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
