#import "nelson_help.typ": *

= nflow\_solvers <nflow_gui:nflow_solvers>

Choisir comment un diagramme est intégré (choix du solveur).

== Syntaxe

- #raw("Page concept : pas fixe vs solveurs ODE globaux, tolérances, génération de code");

== Description

Un solveur décide comment nflow fait avancer un modèle dans le temps. Ce choix ne compte que si le modèle possède des états continus, comme des intégrateurs, des fonctions de transfert ou des composants physiques. Un modèle construit uniquement avec des blocs discrets ou logiques donne le même résultat quel que soit le solveur.

 nflow propose deux voies d'intégration. Le moteur #strong[discret à pas fixe]; par défaut met à jour chaque bloc une fois par échantillon du modèle (le #strong[sampleTime]; du diagramme) et intègre chaque bloc continu séparément par un pas d'Euler explicite. Sélectionner un #strong[solveur]; bascule sur la voie #strong[ODE globale]; : nflow rassemble tous les états continus en un seul vecteur et les intègre ensemble, avec détection de passage par zéro et, pour les solveurs adaptatifs, contrôle automatique du pas. La voie globale est plus précise quand les états continus sont couplés ; le moteur discret est plus simple et plus rapide pour les modèles échantillonnés ou pilotés par de la logique.

 #strong[Sélectionner un solveur];

 Renseignez le champ #strong[solver]; du modèle avec #strong[set\_param(model, 'Solver', nom)];, ou depuis #strong[Paramètres de simulation]; dans le menu Simulation de l'éditeur (les réglages s'ouvrent dans l'onglet Modèle de l'inspecteur). Sans solveur défini, ou avec #strong['discrete'];, le moteur à pas fixe s'exécute, et les modèles existants conservent leur comportement.

 #strong[Comment choisir];

 

- Modèle échantillonné ou purement logique, sans état continu : gardez #strong[discrete];. Un solveur à pas variable exécute aussi un tel modèle : il intègre un état fictif et s'arrête quand même aux passages par zéro et aux événements entre les échantillons (par exemple les horloges d'un FMU Model Exchange sans état continu).
- Dynamique continue, un pas fixe convient, et vous pourriez générer du code : utilisez #strong[ode4];.
- Dynamique rapide ou mal connue, et vous voulez de la précision sans régler le pas : utilisez #strong[ode45];.
- Système raide, avec des constantes de temps séparées de plusieurs ordres de grandeur, simulation seulement : utilisez un backend CVODES raide (#strong[variableStiff]; ou #strong[cvodesBdf];).
- Modèle acausal (physique) : utilisez #strong[dae]; (voir #strong[nflow\_build\_model];). #strong[Solveurs disponibles];

 

- #strong[discrete]; (défaut) : pas fixe, Euler par bloc pour les états continus.
- #strong[ode1]; : Euler explicite à pas fixe sur l'état global.
- #strong[ode4]; : Runge-Kutta classique d'ordre 4 à pas fixe, bien plus précis qu'ode1 au même pas.
- #strong[ode45]; : Dormand-Prince 5(4) adaptatif natif. Il prend des sous-pas variables dans chaque intervalle de communication, contrôlés par les tolérances.
- #strong[variableNonstiff];, #strong[variableStiff];, #strong[cvodesBdf];, #strong[cvodesAdams]; : backends CVODES (SUNDIALS) adaptatifs. Utilisez une variante raide quand la dynamique a des échelles de temps très séparées.
- #strong[dae]; : pour les modèles acausaux (physiques), résolus comme un système d'équations différentielles-algébriques. Requis pour les modèles électriques, thermiques et mécaniques. #strong[Tolérances];

 Les solveurs adaptatifs sont contrôlés par #strong[RelTol]; (relative, défaut 1e-6), #strong[AbsTol]; (absolue, défaut 1e-8) et un plafond optionnel #strong[MaxStep];. Réglez-les avec #strong[set\_param];, dans les champs du diagramme, ou dans les champs de tolérance de l'éditeur (affichés quand un solveur à pas variable est choisi). Des tolérances plus serrées donnent une trajectoire plus précise au prix de plus de sous-pas. Les tolérances n'ont aucun effet sur les solveurs à pas fixe, qui suivent le pas que vous fixez.

 #strong[Génération de code];

 Les solveurs à pas fixe #strong[ode1]; et #strong[ode4]; et le solveur adaptatif #strong[ode45]; sont abaissés en C et Rust autonomes par #strong[nflow\_codegenerate]; et #strong[NFlow.exportfmu];. Le code généré reproduit l'intégration globale du moteur (le pas de temps ode45 généré reproduit le backend ode45) et correspond à la simulation. Les backends CVODES et IDAS n'ont pas d'abaissement embarqué et sont rejetés par la génération de code avec un message explicite. Pour exporter un tel modèle, passez-le en ode4 ou ode45, ou simulez-le avec le solveur au lieu de générer du code.

 #strong[Erreurs fréquentes];

 

- Régler #strong[RelTol]; ou #strong[AbsTol]; sur un solveur à pas fixe : les tolérances n'agissent que sur les solveurs adaptatifs (ode45 et les backends CVODES).
- Choisir un backend CVODES ou IDAS, puis générer du code : la génération de code les rejette. Utilisez ode4 ou ode45 pour l'export.
- Laisser le moteur discret par défaut sur un modèle continu raide ou fortement couplé : passez en ode45 ou en backend raide pour une trajectoire précise.
- Exécuter un modèle acausal sans #strong['dae']; : les modèles physiques nécessitent le solveur DAE. #strong[Raison du défaut];

 Le défaut reste à pas fixe pour que chaque modèle existant continue de produire la même trajectoire, et pour que le code généré corresponde par construction à la simulation par défaut. Passer à un solveur global est un changement d'une ligne.

 #strong[Arrêter et réinitialiser];

 Stop termine l'exécution courante tout en conservant les résultats déjà calculés. Reset remet aussi le temps de simulation à zéro et efface les résultats affichés. Aucune de ces commandes ne modifie le solveur configuré.


== Voir aussi

#nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_codegenerate>)[nflow\_codegenerate];, #nlink(<nflow_gui:nflow_multirate>)[nflow\_multirate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
