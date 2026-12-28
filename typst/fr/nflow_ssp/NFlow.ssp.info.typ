#import "nelson_help.typ": *

= NFlow.ssp.info <nflow_ssp:NFlow.ssp.info>

Résumé d'un paquet SSP ou d'une description de structure système.

== Syntaxe

- #raw("s = NFlow.ssp.info(sspFile)");

== Argument d'entrée

/ sspFile: vecteur de caractères ou chaîne scalaire : chemin d'un paquet SSP (#strong[.ssp];) ou d'une description de structure système (#strong[.ssd];).

== Argument de sortie

/ s: structure : #strong[name];, #strong[components];, #strong[connections];, #strong[systemConnectors];, #strong[version];, #strong[variant];, #strong[variants];, #strong[valid];, #strong[validation];, #strong[exportableTo10];, #strong[exportIssues]; et #strong[diagnostics]; (voir la description).

== Description

#strong[NFlow.ssp.info]; lit le fichier avec #strong[NFlow.ssp.read];, sans charger aucun modèle de composant, et le résume :

 

#table(
  columns: 2,
  [Champ], [Contenu], 
  [#strong[name];], [nom de la structure système.], 
  [#strong[components];], [tableau de structures {#strong[name];, #strong[source];, #strong[type];, #strong[implementation];, #strong[parameterSources];, #strong[inlineParameters];} : les composants du système racine et de ses systèmes imbriqués. #strong[parameterSources]; est la cellule des fichiers #strong[.ssv]; liés au composant ; #strong[inlineParameters]; contient les valeurs écrites dans la description (nombres en double, valeurs booléennes en logical, les autres valeurs telles qu'écrites).], 
  [#strong[connections];], [tableau de structures {#strong[startElement];, #strong[startConnector];, #strong[endElement];, #strong[endConnector];} du système racine et de ses systèmes imbriqués ; un élément vide désigne un connecteur du système lui-même.], 
  [#strong[systemConnectors];], [tableau de structures {#strong[name];, #strong[kind];} : connecteurs du système racine.], 
  [#strong[version];, #strong[variant];, #strong[variants];], [version SSP de la description ('1.0' ou '2.0'), description lue et toutes les descriptions d'un paquet.], 
  [#strong[valid];, #strong[validation];], [résultat et rapport de #strong[NFlow.ssp.validate];.], 
  [#strong[exportableTo10];, #strong[exportIssues];], [#strong[true]; lorsque le contenu peut être écrit en SSP 1.0 sans perte, sinon les raisons qui l'empêchent.], 
  [#strong[diagnostics];], [diagnostics de #strong[NFlow.ssp.read];.], 
)

== Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemple

Inspecter la composition de transmission régulée fournie

``````matlab
f = [modulepath('nflow_fmi', 'root'), '/examples/ControlledDrivetrain.ssp'];
s = NFlow.ssp.info(f);
disp(s.name);
disp({s.components.name});
disp(numel(s.connections));
disp(s.valid);
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
