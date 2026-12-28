# nflow\_solvers

Choisir comment un diagramme est intégré (choix du solveur).

## 📝 Syntaxe

- Page concept : pas fixe vs solveurs ODE globaux, tolérances, génération de code

## 📄 Description


Un solveur décide comment nflow fait avancer un modèle dans le temps. Ce choix ne compte que si le modèle possède des états continus, comme des intégrateurs, des fonctions de transfert ou des composants physiques. Un modèle construit uniquement avec des blocs discrets ou logiques donne le même résultat quel que soit le solveur. 

nflow propose deux voies d'intégration. Le moteur <b>discret à pas fixe</b> par défaut met à jour chaque bloc une fois par échantillon du modèle (le <b>sampleTime</b> du diagramme) et intègre chaque bloc continu séparément par un pas d'Euler explicite. Sélectionner un <b>solveur</b> bascule sur la voie <b>ODE globale</b> : nflow rassemble tous les états continus en un seul vecteur et les intègre ensemble, avec détection de passage par zéro et, pour les solveurs adaptatifs, contrôle automatique du pas. La voie globale est plus précise quand les états continus sont couplés ; le moteur discret est plus simple et plus rapide pour les modèles échantillonnés ou pilotés par de la logique. 

<b>Sélectionner un solveur</b> 

Renseignez le champ <b>solver</b> du modèle avec <b>set\_param(model, 'Solver', nom)</b>, ou depuis <b>Paramètres de simulation</b> dans le menu Simulation de l'éditeur (les réglages s'ouvrent dans l'onglet Modèle de l'inspecteur). Sans solveur défini, ou avec <b>'discrete'</b>, le moteur à pas fixe s'exécute, et les modèles existants conservent leur comportement. 

<b>Comment choisir</b> 

- Modèle échantillonné ou purement logique, sans état continu : gardez <b>discrete</b>. Un solveur à pas variable exécute aussi un tel modèle : il intègre un état fictif et s'arrête quand même aux passages par zéro et aux événements entre les échantillons (par exemple les horloges d'un FMU Model Exchange sans état continu). 
- Dynamique continue, un pas fixe convient, et vous pourriez générer du code : utilisez <b>ode4</b>. 
- Dynamique rapide ou mal connue, et vous voulez de la précision sans régler le pas : utilisez <b>ode45</b>. 
- Système raide, avec des constantes de temps séparées de plusieurs ordres de grandeur, simulation seulement : utilisez un backend CVODES raide (<b>variableStiff</b> ou <b>cvodesBdf</b>). 
- Modèle acausal (physique) : utilisez <b>dae</b> (voir <b>nflow\_build\_model</b>). 

<b>Solveurs disponibles</b> 

- <b>discrete</b> (défaut) : pas fixe, Euler par bloc pour les états continus. 
- <b>ode1</b> : Euler explicite à pas fixe sur l'état global. 
- <b>ode4</b> : Runge-Kutta classique d'ordre 4 à pas fixe, bien plus précis qu'ode1 au même pas. 
- <b>ode45</b> : Dormand-Prince 5(4) adaptatif natif. Il prend des sous-pas variables dans chaque intervalle de communication, contrôlés par les tolérances. 
- <b>variableNonstiff</b>, <b>variableStiff</b>, <b>cvodesBdf</b>, <b>cvodesAdams</b> : backends CVODES (SUNDIALS) adaptatifs. Utilisez une variante raide quand la dynamique a des échelles de temps très séparées. 
- <b>dae</b> : pour les modèles acausaux (physiques), résolus comme un système d'équations différentielles-algébriques. Requis pour les modèles électriques, thermiques et mécaniques. 

<b>Tolérances</b> 

Les solveurs adaptatifs sont contrôlés par <b>RelTol</b> (relative, défaut 1e-6), <b>AbsTol</b> (absolue, défaut 1e-8) et un plafond optionnel <b>MaxStep</b>. Réglez-les avec <b>set\_param</b>, dans les champs du diagramme, ou dans les champs de tolérance de l'éditeur (affichés quand un solveur à pas variable est choisi). Des tolérances plus serrées donnent une trajectoire plus précise au prix de plus de sous-pas. Les tolérances n'ont aucun effet sur les solveurs à pas fixe, qui suivent le pas que vous fixez. 

<b>Génération de code</b> 

Les solveurs à pas fixe <b>ode1</b> et <b>ode4</b> et le solveur adaptatif <b>ode45</b> sont abaissés en C et Rust autonomes par <b>nflow\_codegenerate</b> et <b>NFlow.exportfmu</b>. Le code généré reproduit l'intégration globale du moteur (le pas de temps ode45 généré reproduit le backend ode45) et correspond à la simulation. Les backends CVODES et IDAS n'ont pas d'abaissement embarqué et sont rejetés par la génération de code avec un message explicite. Pour exporter un tel modèle, passez-le en ode4 ou ode45, ou simulez-le avec le solveur au lieu de générer du code. 

<b>Erreurs fréquentes</b> 

- Régler <b>RelTol</b> ou <b>AbsTol</b> sur un solveur à pas fixe : les tolérances n'agissent que sur les solveurs adaptatifs (ode45 et les backends CVODES). 
- Choisir un backend CVODES ou IDAS, puis générer du code : la génération de code les rejette. Utilisez ode4 ou ode45 pour l'export. 
- Laisser le moteur discret par défaut sur un modèle continu raide ou fortement couplé : passez en ode45 ou en backend raide pour une trajectoire précise. 
- Exécuter un modèle acausal sans <b>'dae'</b> : les modèles physiques nécessitent le solveur DAE. 

<b>Raison du défaut</b> 

Le défaut reste à pas fixe pour que chaque modèle existant continue de produire la même trajectoire, et pour que le code généré corresponde par construction à la simulation par défaut. Passer à un solveur global est un changement d'une ligne. 

<b>Arrêter et réinitialiser</b> 

Stop termine l'exécution courante tout en conservant les résultats déjà calculés. Reset remet aussi le temps de simulation à zéro et efface les résultats affichés. Aucune de ces commandes ne modifie le solveur configuré.


## 🔗 Voir aussi

[sim](../nflow_engine/sim.md), [set_param](../nflow_engine/set_param.md), [nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_codegenerate](../nflow_engine/nflow_codegenerate.md), [nflow_multirate](../nflow_gui/nflow_multirate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
