# NFlow.importers

Les importeurs de modèles enregistrés.

## 📝 Syntaxe

- list = NFlow.importers()

## 📤 Argument de sortie

- list - un tableau de structures, trié par extension, avec les champs <b>extension</b> (en minuscules, avec son point), <b>handler</b> (le nom de la fonction), <b>description</b> et <b>module</b>.

## 📄 Description


<b>NFlow.importers</b> liste les importeurs déclarés avec <b>NFlow.registerImporter</b> : les formats que <b>open\_system</b>, <b>load\_system</b>, <b>uiopen</b>, les associations de fichiers et le menu Importer de l'éditeur savent ouvrir.

## 💡 Exemple

Les extensions et leurs modules.

```matlab
list = NFlow.importers();
[{list.extension}; {list.module}]
```


## 🔗 Voir aussi

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.unregisterImporter](../nflow_engine/NFlow.unregisterImporter.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
