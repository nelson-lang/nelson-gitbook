#import "nelson_help.typ": *

= NFlow.fmi.toBlock <nflow_fmi:NFlow.fmi.toBlock>

Transforme une FMU en bloc natif nflow (manifeste).

== Syntaxe

- #raw("block = NFlow.fmi.toBlock(fmu)");
- #raw("block = NFlow.fmi.toBlock(fmu, name, value)");

== Argument d'entrée

/ fmu: une chaîne : le chemin d'une archive #strong[.fmu]; ou d'un répertoire de FMU déjà extrait.
/ name, value: paires d'options : #strong['Name']; (libellé du bloc \/ titre de bibliothèque, par défaut l'identifiant de modèle de la FMU), #strong['IconDir']; (répertoire d'extraction de l'icône), #strong['LibraryFile']; (écrit aussi un #strong[library.json]; à un bloc à ce chemin), #strong['LibraryId']; (l'identifiant de bibliothèque, par défaut #strong[user.\<name\>];).

== Argument de sortie

/ block: une structure décrivant le bloc généré, dans le même schéma qu'une entrée de bloc de #strong[library.json];.

== Description

#strong[NFlow.fmi.toBlock]; est l'assistant d'import de FMU de nflow. Il lit la #strong[modelDescription.xml]; d'une FMU et produit un bloc nflow d'aspect natif : un port d'entrée par variable de causalité #strong[input];, un port de sortie par #strong[output];, les paramètres de la FMU, son icône (le #strong[model.png]; s'il est présent, sinon un rendu de repli avec libellé), et un paramètre #strong[path]; par défaut pointant vers la #strong[.fmu];.

 Une horloge d'entrée périodique (FMI 3.0) n'a pas de port : le bloc la déclenche selon son intervalle. Une horloge d'entrée déclenchée est un port d'entrée et une horloge de sortie un port de sortie. Une FMU qui ne fournit que l'interface Scheduled Execution reçoit #strong[interfaceType]; #strong['scheduledExecution'];.

 Le bloc généré vise le gestionnaire #strong[fmu]; du moteur : le poser donne un bloc FMU fonctionnel qui se simule via le chemin FMI existant, sans nouveau runtime. L'intérêt est côté édition : une FMU devient un bloc de palette de première classe, nommé et doté d'une icône, au lieu d'une boîte générique. Cela se marie avec le pont Modelica, dont #strong[NFlow.modelica.toFmu]; produit des FMU que #strong[NFlow.fmi.toBlock]; peut ensuite envelopper.

 Avec l'option #strong['LibraryFile'];, un #strong[library.json]; à un bloc est également écrit, prêt à charger dans l'éditeur nflow. Beaucoup de FMU ne fournissent pas d'icône ; le rendu est alors un repli propre avec libellé.


== Exemples

Importer une FMU de référence en bloc et écrire une bibliothèque.

``````matlab
fmu = [modulepath('nflow_fmi'), '/examples/VanDerPol.fmu'];
block = NFlow.fmi.toBlock(fmu, 'Name', 'VanDerPol', 'LibraryFile', [tempdir(), '/vdp.json'])
``````

Envelopper un modèle Modelica compilé via le pont.

``````matlab
src = sprintf('model FO\n  output Real x(start = 1.0);\nequation\n  der(x) = -x;\nend FO;\n');
fmu = NFlow.modelica.toFmu(src);
block = NFlow.fmi.toBlock(fmu, 'Name', 'FirstOrder')
``````


== Voir aussi

#nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info];, #nlink(<nflow_fmi:NFlow.modelica.toFmu>)[NFlow.modelica.toFmu];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
