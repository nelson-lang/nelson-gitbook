# NFlow.unregisterImporter

Retire l'importeur de modèles d'une extension de fichier.

## 📝 Syntaxe

- NFlow.unregisterImporter(ext)
- tf = NFlow.unregisterImporter(ext)

## 📥 Argument d'entrée

- ext - une extension de fichier, avec ou sans son point ; la casse est ignorée.

## 📤 Argument de sortie

- tf - vrai quand un importeur a été retiré, faux quand aucun n'était enregistré pour l'extension.

## 📄 Description


<b>NFlow.unregisterImporter</b> retire l'importeur déclaré avec <b>NFlow.registerImporter</b>. Un module l'appelle dans son <b>etc/finish.m</b>. Ensuite, les fichiers de cette extension ne sont plus importés par <b>open\_system</b>, <b>load\_system</b> ni <b>uiopen</b>.

## 💡 Exemple

etc/finish.m d'un module qui a enregistré les fichiers '.xyz'.

```matlab
NFlow.unregisterImporter('.xyz');
```


## 🔗 Voir aussi

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.importers](../nflow_engine/NFlow.importers.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
