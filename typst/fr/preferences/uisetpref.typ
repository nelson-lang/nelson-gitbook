#import "nelson_help.typ": *

= uisetpref <preferences:uisetpref>

Réinitialise les réponses enregistrées par les boîtes de dialogue uigetpref.

== Syntaxe

- #raw("uisetpref('clearall')");
- #raw("s = uisetpref('clearall')");

== Argument d'entrée

/ 'clearall': un vecteur de caractères ou une chaîne scalaire : la seule commande prise en charge (sans tenir compte de la casse).

== Argument de sortie

/ s: une structure contenant toutes les préférences enregistrées après la réinitialisation, rangées par groupe comme pour getpref().

== Description

#strong[uisetpref('clearall')]; remet à #strong['ask']; chaque préférence utilisée par une boîte de dialogue #strong[uigetpref];. Le prochain appel à #strong[uigetpref]; pour ces préférences affiche de nouveau la boîte de dialogue.

 Les préférences créées uniquement avec #strong[setpref]; ou #strong[addpref]; ne sont pas modifiées. Toute autre commande lève une erreur.

 #strong[uisetpref]; n'ouvre pas de boîte de dialogue et fonctionne aussi sans interface graphique.


== Exemple

Réinitialise les réponses enregistrées pour que les questions soient de nouveau posées.

``````matlab
answer = uigetpref('myToolboxDemo', 'saveOnExit', 'Exit', ...
  'Save the workspace before exiting?', {'Yes', 'No'})
uisetpref('clearall');
getpref('myToolboxDemo', 'saveOnExit')
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:uigetpref>)[uigetpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
