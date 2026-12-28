#import "nelson_help.typ": *

= NFlow.fmi.build <nflow_fmi:NFlow.fmi.build>

Compile les sources C d'une FMU pour cette plateforme.

== Syntaxe

- #raw("fmuPath = NFlow.fmi.build(fmuFile)");
- #raw("fmuPath = NFlow.fmi.build(fmuFile, outFile)");
- #raw("[fmuPath, built] = NFlow.fmi.build(..., 'OnlyIfMissing', tf)");

== Argument d'entrée

/ fmuFile: une chaîne scalaire ou un vecteur ligne de caractères : le chemin d'une archive #strong[.fmu]; (FMI 2.0 ou 3.0).
/ outFile: une chaîne scalaire ou un vecteur ligne de caractères : la FMU à écrire. Sans lui, #strong[fmuFile]; est mise à jour sur place.
/ 'OnlyIfMissing': un logique : #strong[true]; laisse telle quelle une FMU qui contient déjà un binaire pour cette plateforme (elle est seulement copiée vers #strong[outFile];). Par défaut : #strong[false];.

== Argument de sortie

/ fmuPath: un vecteur ligne de caractères : le chemin de la FMU écrite.
/ built: un logique : #strong[true]; lorsque les sources ont été compilées.

== Description

#strong[NFlow.fmi.build]; compile les sources C livrées dans une FMU en une bibliothèque partagée pour la plateforme courante, et l'ajoute à l'archive sous #strong[binaries\/\<plateforme\>\/\<modelIdentifier\>];. Une FMU qui ne livre que ses sources peut alors être simulée par les blocs #strong[fmu]; et #strong[fmuMe];, #strong[NFlow.fmi.coSimulate]; et #strong[NFlow.fmi.modelExchange];.

 Les fichiers sources, définitions du préprocesseur et répertoires d'inclusion sont lus dans #strong[sources\/buildDescription.xml]; pour FMI 3.0, et dans les #strong[SourceFiles]; des interfaces Co-Simulation et Model Exchange de la description de modèle pour FMI 2.0. Les en-têtes FMI utilisés pour la compilation sont fournis avec Nelson.

 Le dossier de plateforme suit le standard FMI : un tuple de plateforme comme #strong[x86\_64-windows];, #strong[x86\_64-linux]; ou #strong[aarch64-windows]; pour FMI 3.0, et #strong[win64];, #strong[linux64]; ou #strong[darwin64]; pour FMI 2.0 sur les plateformes x86.

 Un compilateur C doit être configuré (#strong[havecompiler];, #strong[configuremsvc]; ou #strong[configuremingw];) ; CMake pilote la compilation.

 #strong[NFlow.ssp.import]; appelle #strong[NFlow.fmi.build]; avec #strong['OnlyIfMissing']; sur les modèles de composants d'un paquet SSP qui n'ont pas de binaire pour cette plateforme : la copie du paquet placée à côté du modèle est compilée, le paquet reste inchangé, et le rapport d'import contient une entrée #strong[fmuBuilt];.

 Des erreurs sont levées lorsque la FMU est introuvable (#strong[fmuNotFound];), ne déclare aucun fichier source (#strong[noSources];), lorsqu'aucun compilateur n'est configuré (#strong[noCompiler];) ou lorsque la compilation échoue (#strong[buildFailed];).


== Exemples

Une FMU qui contient déjà un binaire pour cette plateforme est conservée telle quelle.

``````matlab
fmu = [modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'];
[p, built] = NFlow.fmi.build(fmu, [tempdir(), '/Dahlquist_copy.fmu'], 'OnlyIfMissing', true)
``````

Compiler une FMU qui ne livre que ses sources (nécessite un compilateur C).

``````matlab
tree = [tempname(), '_dahlquist'];
unzip([modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'], tree);
rmdir([tree, '/binaries'], 's');
src = [tempdir(), '/DahlquistSources.fmu'];
zip(src, {[tree, '/modelDescription.xml'], [tree, '/sources']}, [tree, '/']);
p = NFlow.fmi.build(src);
r = NFlow.fmi.coSimulate(p, 1, 0.1);
r.outputs(end)
``````


== Voir aussi

#nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info];, #nlink(<nflow_fmi:NFlow.fmi.coSimulate>)[NFlow.fmi.coSimulate];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.1.0], [version initiale],
)

// Auteur: Allan CORNET
