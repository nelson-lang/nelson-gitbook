#import "nelson_help.typ": *

= Import FMI NFlow

Le module FMI de NFlow importe des unités de maquette fonctionnelle (FMU) conformes au standard #strong[FMI 3.0]; et les exécute comme composants de co-simulation ou de Model Exchange.

 NFlow est actuellement publié en version #strong[1.0.0-beta.1]; : fonctionnel et testé, mais les détails de ses interfaces et de son format de fichier peuvent encore évoluer selon les retours.

 Il lit la description de modèle d'une FMU, expose ses variables et ses interfaces, et soit piloté une co-simulation à pas fixe (la FMU possède son solveur), soit intègre une FMU Model Exchange avec le solveur de NFlow, en enregistrant les sorties de la FMU au cours du temps.

 Les fonctions acceptent aussi bien une archive #strong[.fmu]; qu'un répertoire de FMU déjà extrait. Les archives sont décompressées avec un extracteur durci contre le ZIP-slip dans un répertoire temporaire supprimé automatiquement.

 Cet import alimente aussi deux blocs dans l'éditeur NFlow (catégorie #strong[FMI];) : un bloc #strong[FMU (CS)]; (co-simulation) et un bloc #strong[FMU (ME)]; (Model Exchange, dont les états continus rejoignent le solveur global du diagramme). Posez un bloc, cliquez sur #strong[Browse FMU...]; pour choisir un #strong[.fmu];, et ses ports d'entrée et de sortie sont configurés automatiquement d'après la description de modèle. Des diagrammes de démonstration prêts à ouvrir pour plusieurs FMU de référence (VanDerPol, BouncingBall, Dahlquist, StateSpace, Feedthrough) sont fournis dans le répertoire #strong[examples]; du module.

 
#table(
  columns: 2,
  table.header([Domaine], [Entrées principales], ),
  [Description de modèle], [#strong[NFlow.fmi.info];], 
  [Co-simulation], [#strong[NFlow.fmi.coSimulate];], 
  [Model Exchange], [#strong[NFlow.fmi.modelExchange];], 
  [Pont Modelica], [#strong[NFlow.modelica.info];, #strong[NFlow.modelica.configure];, #strong[NFlow.modelica.toFmu];], 
  [Assistant d'import FMU], [#strong[NFlow.fmi.toBlock];], 
  [Compilation depuis les sources], [#strong[NFlow.fmi.build];], 
)
 L'#strong[assistant d'import FMU]; (#strong[NFlow.fmi.toBlock];) transforme n'importe quelle FMU en bloc nflow d'aspect natif -- ports d'entrée et de sortie d'après la description de modèle, paramètres et icône de la FMU -- prêt à déposer dans une bibliothèque. Il se marie avec le pont Modelica : #strong[NFlow.modelica.toFmu]; produit une FMU, #strong[NFlow.fmi.toBlock]; l'enveloppe en bloc.

 Le #strong[pont Modelica]; permet à un modèle nflow d'inclure un bloc #strong[modelica]; qui référence un modèle Modelica. À la simulation, le modèle est compilé en FMU avec un #strong[OpenModelica]; installé par l'utilisateur puis importé via le chemin FMI ci-dessus, de sorte que des modèles Modelica physiques (acausaux) se simulent aux côtés des blocs ordinaires. #strong[NFlow.modelica.info]; et #strong[NFlow.modelica.configure]; indiquent et sélectionnent l'OpenModelica utilisé ; #strong[NFlow.modelica.toFmu]; réalise la compilation. Des exemples (RC, RLC, masse-ressort-amortisseur) sont fournis dans le répertoire #strong[examples\/modelica]; du module.

 #strong[Prérequis :]; le pont Modelica est la seule partie de ce module qui nécessite un outil externe. OpenModelica n'est #strong[pas fourni]; avec Nelson ; installez-le vous-même (depuis le projet OpenModelica), et assurez-vous que l'installation est suffisamment complète pour exporter des FMU -- elle doit fournir le runtime d'export FMI sous #strong[share\/omc\/runtime\/c\/fmi];, qu'une installation minimale peut omettre. nflow détecte automatiquement OpenModelica dans l'ordre suivant : un chemin défini avec #strong[NFlow.modelica.configure];, les variables d'environnement #strong[NELSON\_OPENMODELICA\_HOME]; et #strong[OPENMODELICAHOME];, les répertoires d'installation standard, puis #strong[PATH];. Exécutez #strong[NFlow.modelica.info]; pour vérifier qu'un OpenModelica utilisable est trouvé. Le reste du module (import de FMU, co-simulation, Model Exchange) ne requiert aucun outil externe.

== Functions

- #nlink(<nflow_fmi:NFlow.fmi.build>)[NFlow.fmi.build]: Compile les sources C d'une FMU pour cette plateforme.
- #nlink(<nflow_fmi:NFlow.fmi.coSimulate>)[NFlow.fmi.coSimulate]: Exécute une co-simulation à pas fixe d'une FMU FMI 2.0 ou 3.0.
- #nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info]: Lit la description de modèle d'une FMU FMI 2.0 ou 3.0.
- #nlink(<nflow_fmi:NFlow.fmi.modelExchange>)[NFlow.fmi.modelExchange]: Importe et intègre une FMU FMI 2.0 ou 3.0 Model Exchange.
- #nlink(<nflow_fmi:NFlow.fmi.toBlock>)[NFlow.fmi.toBlock]: Transforme une FMU en bloc natif nflow (manifeste).
- #nlink(<nflow_fmi:NFlow.modelica.configure>)[NFlow.modelica.configure]: Définit ou interroge l'OpenModelica du pont Modelica de nflow.
- #nlink(<nflow_fmi:NFlow.modelica.info>)[NFlow.modelica.info]: Indique l'OpenModelica utilisé par le pont Modelica de nflow.
- #nlink(<nflow_fmi:NFlow.modelica.toFmu>)[NFlow.modelica.toFmu]: Compile un modèle Modelica en FMU avec OpenModelica.


#nested[
#pagebreak(weak: true)
#include "NFlow.fmi.build.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.coSimulate.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.info.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.modelExchange.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.toBlock.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.configure.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.info.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.toFmu.typ"
]
