#import "../nelson_help.typ": *

= fmu <nflow_blocks:fmi.fmu>


#block-icon(image("fmu.svg"))

Exécute une FMU de co-simulation dans un diagramme NFlow.

== Syntaxe

- #raw("Type de bloc : fmu");

== Description

La version navigateur WebAssembly prend en charge les composants FMI 3.0 Co-Simulation dans binaries\/wasm32-wasip2, avec des ports vectoriels numériques et booléens. Utilisez Browse FMU pour importer une archive. Les démos de référence contiennent les binaires natifs et Wasm.

 Le bloc #strong[FMU (CS)]; charge l'archive sélectionnée par #strong[path]; et avance son instance de co-simulation avec la simulation NFlow.

 Après l'import, les ports et paramètres du bloc suivent les variables exposées par la description du modèle FMU.

 #strong[SampleTime]; est le pas de communication du bloc : la FMU avance de ce pas à chacun de ses instants d'échantillonnage et maintient ses sorties entre deux. La valeur par défaut, #strong[-1];, hérite du pas de base du modèle. Un pas d'échantillonnage doit être un multiple entier du pas de base et s'applique aux blocs FMU de premier niveau. #strong[parameterValues]; associe des noms de paramètres de la FMU aux valeurs fixées avant son initialisation.

 #strong[Initialisation.]; Les FMU du modèle sont initialisées ensemble : chacune reste en mode initialisation pendant l'échange des valeurs de ses entrées connectées, de sorte qu'une chaîne de composants démarre avec des valeurs cohérentes à l'instant initial ; chaque FMU quitte ensuite le mode initialisation avant son premier pas. L'échange est répété jusqu'à ce que les sorties des FMU varient d'au plus #strong[couplingTol];, ou #strong[couplingMaxIter]; fois (réglages du modèle).

 #strong[parameterSources]; liste des liens de paramètres calculés, chacun une structure aux champs #strong[parameter]; (un paramètre de cette FMU), #strong[block]; (l'identifiant d'un autre bloc FMU du même niveau du modèle) et #strong[variable]; (une variable de cette FMU, en général un paramètre calculé). Pendant l'initialisation, le paramètre prend la valeur de la variable : une valeur que la source calcule à partir de ses propres paramètres est ainsi transmise. NFlow.ssp.import écrit ces liens pour les connexions de paramètres SSP entre composants.

 #strong[outputDataTypes]; donne le type de signal de chaque port de sortie : #strong['int64']; ou #strong['uint64']; font du port un signal entier 64 bits exact qui porte la valeur Int64 \/ UInt64 de la FMU sans arrondi (valeurs au-delà de 2^53 comprises) ; toute autre valeur garde un port double. Les entrées Int64 et UInt64 reçoivent la valeur exacte d'un signal int64 \/ uint64. NFlow.fmi.toBlock, l'inspection de FMU de l'éditeur et NFlow.ssp.import remplissent #strong[outputDataTypes]; d'après la description du modèle (FMI 3.0).

 Les variables String (FMI 2.0 et 3.0) et Binary (FMI 3.0) d'entrée ou de sortie deviennent des ports chaîne. Une sortie chaîne demande #strong['string']; dans #strong[outputDataTypes]; ; une valeur Binary circule sous forme de texte hexadécimal minuscule (deux chiffres par octet). Une entrée chaîne demande un signal chaîne (voir les blocs String) ; non connectée, elle reçoit la chaîne vide.

 #strong[Horloges (FMI 3.0).]; Une horloge d'entrée périodique (intervalle constant, fixed, calculated, tunable, changing ou countdown) n'a pas de port : le bloc la déclenche selon son intervalle, à partir de l'instant initial augmenté de son décalage. Lorsque le FMU accepte des pas de communication de taille variable (#strong[canHandleVariableCommunicationStepSize];), un pas de communication qui contient des déclenchements est coupé à chacun d'eux, de sorte que chaque horloge se déclenche à son propre instant ; sinon une horloge se déclenche au premier point de communication égal ou postérieur à son échéance, et le pas de communication doit diviser l'intervalle de l'horloge. Une horloge d'entrée déclenchée est un port d'entrée qui se déclenche sur un front montant de son signal (de zéro ou moins à plus de zéro ; le premier échantillon fixe seulement le niveau de référence). Une horloge de sortie est un port de sortie qui vaut 1 pendant le pas de communication où elle s'est déclenchée et 0 sinon. Les entrées d'une horloge sont écrites lorsqu'elle se déclenche et ses sorties sont lues à cet instant ; elles gardent leur valeur jusqu'au déclenchement suivant. Il en va de même pour les variables String et Binary, qui ne sont échangées qu'en mode événement. En co-simulation, les horloges se déclenchent en mode événement aux points de communication.

 #strong[interfaceType]; choisit l'interface du FMU : #strong['coSimulation']; (par défaut) ou #strong['scheduledExecution']; (FMI 3.0). En exécution planifiée, le FMU n'a pas de fonction de pas : à chaque pas de communication, le bloc active la partition du modèle de chaque horloge qui se déclenche, à l'instant exact du déclenchement et dans l'ordre chronologique. Un FMU qui ne fournit que l'exécution planifiée l'utilise ; NFlow.fmi.toBlock, l'inspection de FMU de l'éditeur et NFlow.ssp.import renseignent alors #strong[interfaceType];.

 
== Voir aussi

#nlink(<nflow_fmi:NFlow.fmi.toBlock>)[NFlow.fmi.toBlock];.
