#import "nelson_help.typ": *

= NFlow.validateLibrary <nflow_engine:NFlow.validateLibrary>

Vérifie un manifeste de bibliothèque de blocs par rapport au format nflow-3.

== Syntaxe

- #raw("NFlow.validateLibrary(library)");
- #raw("tf = NFlow.validateLibrary(library)");
- #raw("[tf, diagnostics] = NFlow.validateLibrary(library)");

== Argument d'entrée

/ library: un fichier #strong[library.json];, le dossier qui le contient, ou une structure qui contient un manifeste.

== Argument de sortie

/ tf: vrai quand le manifeste est une bibliothèque de blocs nflow-3 valide.
/ diagnostics: un tableau de structures aux champs #strong[path]; (un pointeur JSON vers la valeur fautive, '' pour le manifeste entier) et #strong[message];. Vide pour un manifeste valide.

== Description

#strong[NFlow.validateLibrary]; vérifie un manifeste de bibliothèque de blocs en deux passes :

 

- le JSON Schema du format, #strong[resources\/schema\/nflow-3.library.schema.json]; dans le module #strong[nflow\_engine]; : seulement des clés connues, leurs types, leurs valeurs permises. Un genre de paramètre (#strong[paramSpecs];) et un dessin (#strong[render];) prennent l'une de plusieurs formes, distinguées par leur #strong[kind]; ou leur #strong[type]; : les diagnostics sont ceux de la forme que la valeur nomme ;
- ce qu'un schéma ne sait pas exprimer : types de blocs uniques dans la bibliothèque, noms de ports et de broches physiques uniques dans leur bloc, broches physiques présentes exactement sur les blocs acausaux, et valeur par défaut de chaque paramètre (#strong[defaultParams];) du genre que déclare son #strong[paramSpecs];. Sans argument de sortie, les diagnostics sont affichés, un par ligne, sous la forme #strong[chemin: message];.

 La même vérification a lieu au chargement d'une bibliothèque : #strong[NFlow.addlibrarypath]; et l'éditeur ne chargent pas une bibliothèque dont le manifeste n'est pas valide, et le signalent par l'avertissement #strong[Nelson:nflow\_engine:libraryIgnored];, qui en donne les premiers problèmes. #strong[NFlow.validateLibrary]; les liste tous.

 Une structure est d'abord encodée avec #strong[jsonencode]; : un tableau d'un seul élément est encodé comme cet élément ; vérifiez donc un fichier pour valider un manifeste exactement tel qu'il est écrit.


== Exemples

Vérifier une bibliothèque livrée avec NFlow.

``````matlab
NFlow.validateLibrary([modulepath('nflow_blocks'), '/libraries/math'])
``````

Diagnostics d'un manifeste invalide.

``````matlab
f = [tempname(), '_library.json'];
fid = fopen(f, 'wt');
fwrite(fid, ['{"id": "user.demo", "format": "nflow-3", "blocks": [', ...
  '{"type": "demo", "label": "Demo", "phases": ["OUTPUT", "LATER"], ', ...
  '"paramSpecs": {"Mode": {"kind": "enum"}}}]}']);
fclose(fid);
NFlow.validateLibrary(f)
``````


== Voir aussi

#nlink(<nflow_engine:nflow_library_format>)[nflow\_library\_format];, #nlink(<nflow_engine:NFlow.addlibrarypath>)[NFlow.addlibrarypath];, #nlink(<nflow_engine:NFlow.validate>)[NFlow.validate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
