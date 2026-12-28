# nelson.ai.mcp.call

Appelle un outil de l'assistant Nelson dans la session courante.

## 📝 Syntaxe

- result = nelson.ai.mcp.call(name)
- result = nelson.ai.mcp.call(name, args)

## 📥 Argument d'entrée

- name - chaine de caracteres: le nom de l'outil, par exemple 'evaluate\_nelson\_code'.
- args - structure scalaire: les arguments de l'outil, dont les champs suivent le schema d'entree de l'outil.

## 📤 Argument de sortie

- result - structure scalaire avec les champs success, output, error, image, data et duration.

## 📄 Description


<b>nelson.ai.mcp.call</b> execute l'un des outils de l'assistant Nelson directement dans l'interpreteur, sans le transport stdio utilise par <b>nelson.ai.mcp.server</b>. 

C'est le pont in-process utilise par les boucles d'assistant comme <b>nelson.ai.agent</b>. 

Les outils disponibles incluent evaluate\_nelson\_code, run\_nelson\_file, create\_nelson\_plot, get\_nelson\_workspace, get\_nelson\_help, find\_nelson\_symbol, lint\_nelson\_code et check\_nelson\_code. Voir <b>nelson.ai.mcp.info</b> pour la liste complete.

## 💡 Exemple



```matlab
result = nelson.ai.mcp.call('evaluate_nelson_code', struct('code', 'disp(2 + 3)'));
disp(result.output)

```


## 🔗 Voir aussi

[nelson.ai.agent](../ai/nelson.ai.agent.md), [nelson.ai.mcp.info](../ai/nelson.ai.mcp.info.md), [nelson.ai.mcp.server](../ai/nelson.ai.mcp.server.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
