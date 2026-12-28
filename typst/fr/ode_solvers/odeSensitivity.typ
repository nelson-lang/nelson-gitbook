#import "nelson_help.typ": *

= odeSensitivity <ode_solvers:odeSensitivity>

Objet de définition des sensibilités pour les workflows EDO.

== Syntaxe

- #raw("S = odeSensitivity()");
- #raw("S = odeSensitivity(name, value)");

== Description

#strong[odeSensitivity]; stocke les réglages de sensibilité pour le workflow objet #strong[ode];. Nelson résout les sensibilités directes avant pour les problèmes explicites et totalement implicites avec un vecteur numérique de paramètres.

 

#table(
  columns: 3,
  [Objet], [Rôle], [Utilisé par], 
  [#strong[odeSensitivity];], [Stocke une définition reutilisable pour le workflow objet #strong[ode];.], [La propriété correspondante de #strong[ode]; et #strong[solve];.], 
  [Validation], [Vérifie les noms et formes supportés au moment de la construction.], [Les tests et erreurs restent explicites avant intégration.], 
)
 Quand le backend SUNDIALS optionnel est disponible, #strong[cvodesnonstiff];, #strong[cvodesstiff]; et #strong[idas]; utilisent le support natif des sensibilités directes avant pour les problèmes sans callback d'événement. #strong[cvodesnonstiff];, #strong[cvodesstiff]; et #strong[idas]; prennent aussi en charge les gradients adjoints pour les objectifs finals scalaires et les objectifs intégraux scalaires optionnels.

 Le résultat direct #strong[Sensitivity]; est un tableau dimensions état-par-paramètre-par-temps. Les localisations d'événements sans callback renseignent aussi #strong[EventSensitivity];. Le résultat adjoint est #strong[AdjointGradient];, un vecteur ligne ordonne comme #strong[ParameterIndices];. Les fonctions de sortie reçoivent seulement l'état physique. Les matrices de masse, contraintes d'état non négatif et équations a retard sont supportées pour les sensibilités directes explicites. Les callbacks d'événement, parties complexes séparées, fonctions de sortie retardées et adjoints retardes ne sont pas encore pris en charge.

 #strong[Method]; vaut #strong[direct]; par défaut. La valeur #strong[forward]; est acceptée comme alias de #strong[direct];. Avec #strong[Method]; égal à #strong[adjoint];, fournissez #strong[ObjectiveFcn];, #strong[QuadratureFcn];, ou les deux. Ces fonctions sont appelées comme #strong[f(t,y,p)]; et doivent retourner un scalaire réel. #strong[ObjectiveTime]; est réservé aux objectifs au temps final et doit correspondre au temps final de résolution quand il est fourni. #strong[AdjointRelativeTolerance]; et #strong[AdjointAbsoluteTolerance]; remplacent les tolérances du problème backward.


== Exemples

``````matlab
F = ode('ODEFcn', @(t,y,p) p(1) * y, ...
  'InitialValue', 1, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity('ParameterIndices', 1));
R = solve(F, 0, 0.2);
Sfinal = R.Sensitivity(1, 1, length(R.Time))
``````

``````matlab
F = ode('ODEFcn', @(t,y,p) p(1), ...
  'InitialValue', 0, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity(), ...
  'EventDefinition', odeEvent('EventFcn', @(t,y) y - 0.5, 'Response', 'stop'));
R = solve(F, 0, 1);
R.EventSensitivity(1, 1, 1)
``````

``````matlab
F = ode('EquationType', 'fullyimplicit', ...
  'ODEFcn', @(t,y,yp,p) yp + p(1) * y, ...
  'InitialValue', 1, ...
  'InitialSlope', -2, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity());
R = solve(F, 0, 0.2);
Sfinal = R.Sensitivity(1, 1, length(R.Time))
``````

``````matlab
F = ode('ODEFcn', @(t,y,p) p(1) * y, ...
  'InitialValue', 1, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity('Method', 'adjoint', ...
    'ObjectiveFcn', @(t,y,p) y(1)), ...
  'Solver', 'cvodesnonstiff');
R = solve(F, 0, 0.5);
R.AdjointGradient
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:odeJacobian>)[odeJacobian];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
