# NFlow.validateLibrary

Vérifie un manifeste de bibliothèque de blocs par rapport au format nflow-3.

## 📝 Syntaxe

- NFlow.validateLibrary(library)
- tf = NFlow.validateLibrary(library)
- [tf, diagnostics] = NFlow.validateLibrary(library)

## 📥 Argument d'entrée

- library - un fichier <b>library.json</b>, le dossier qui le contient, ou une structure qui contient un manifeste.

## 📤 Argument de sortie

- tf - vrai quand le manifeste est une bibliothèque de blocs nflow-3 valide.
- diagnostics - un tableau de structures aux champs <b>path</b> (un pointeur JSON vers la valeur fautive, '' pour le manifeste entier) et <b>message</b>. Vide pour un manifeste valide.

## 📄 Description


<b>NFlow.validateLibrary</b> vérifie un manifeste de bibliothèque de blocs en deux passes : 

- le JSON Schema du format, <b>resources/schema/nflow-3.library.schema.json</b> dans le module <b>nflow\_engine</b> : seulement des clés connues, leurs types, leurs valeurs permises. Un genre de paramètre (<b>paramSpecs</b>) et un dessin (<b>render</b>) prennent l'une de plusieurs formes, distinguées par leur <b>kind</b> ou leur <b>type</b> : les diagnostics sont ceux de la forme que la valeur nomme ; 
- ce qu'un schéma ne sait pas exprimer : types de blocs uniques dans la bibliothèque, noms de ports et de broches physiques uniques dans leur bloc, broches physiques présentes exactement sur les blocs acausaux, et valeur par défaut de chaque paramètre (<b>defaultParams</b>) du genre que déclare son <b>paramSpecs</b>. 

Sans argument de sortie, les diagnostics sont affichés, un par ligne, sous la forme <b>chemin: message</b>. 

La même vérification a lieu au chargement d'une bibliothèque : <b>NFlow.addlibrarypath</b> et l'éditeur ne chargent pas une bibliothèque dont le manifeste n'est pas valide, et le signalent par l'avertissement <b>Nelson:nflow\_engine:libraryIgnored</b>, qui en donne les premiers problèmes. <b>NFlow.validateLibrary</b> les liste tous. 

Une structure est d'abord encodée avec <b>jsonencode</b> : un tableau d'un seul élément est encodé comme cet élément ; vérifiez donc un fichier pour valider un manifeste exactement tel qu'il est écrit.

## 💡 Exemples

Vérifier une bibliothèque livrée avec NFlow.

```matlab
NFlow.validateLibrary([modulepath('nflow_blocks'), '/libraries/math'])
```
Diagnostics d'un manifeste invalide.

```matlab
f = [tempname(), '_library.json'];
fid = fopen(f, 'wt');
fwrite(fid, ['{"id": "user.demo", "format": "nflow-3", "blocks": [', ...
  '{"type": "demo", "label": "Demo", "phases": ["OUTPUT", "LATER"], ', ...
  '"paramSpecs": {"Mode": {"kind": "enum"}}}]}']);
fclose(fid);
NFlow.validateLibrary(f)
```


## 🔗 Voir aussi

[nflow_library_format](../nflow_engine/nflow_library_format.md), [NFlow.addlibrarypath](../nflow_engine/NFlow.addlibrarypath.md), [NFlow.validate](../nflow_engine/NFlow.validate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
