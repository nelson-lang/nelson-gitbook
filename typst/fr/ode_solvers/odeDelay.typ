#import "nelson_help.typ": *

= odeDelay <ode_solvers:odeDelay>

Objet de définition des délais pour les workflows EDO.

== Syntaxe

- #raw("D = odeDelay()");
- #raw("D = odeDelay(name, value)");

== Description

#strong[odeDelay]; stocke les réglages liés aux équations avec retard résolues par l'objet #strong[ode];.

 

#table(
  columns: 3,
  [Objet], [Rôle], [Utilisé par], 
  [#strong[odeDelay];], [Stocke une définition reutilisable pour le workflow objet #strong[ode];.], [La propriété correspondante de #strong[ode]; et #strong[solve];.], 
  [Validation], [Vérifie les noms et formes supportés au moment de la construction.], [Les tests et erreurs restent explicites avant intégration.], 
)
 Le périmètre actuel prend en charge les entrées #strong[ValueDelay]; et #strong[SlopeDelay]; constantes positives ou fonctions, avec un #strong[History]; numérique ou fonction. Les fonctions de retard sont évaluées comme #strong[d(t,y)]; ou #strong[d(t,y,p)]; et doivent référencer un état passe déjà connu. La fonction EDO reçoit les valeurs retardées avec #strong[f(t, y, z)];. Quand des retards de pente sont présents, elle reçoit #strong[f(t, y, z, zp)];, ou les colonnes de #strong[zp]; contiennent les pentes retardées.

 Les événements, matrices de masse et sensibilités directes sont pris en charge pour les équations avec retard explicites ou linéairement implicites. Les sensibilités adjointes, parties complexes séparées et équations avec retard pleinement implicites ne sont pas encore prises en charge et signalent des erreurs explicites.


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
