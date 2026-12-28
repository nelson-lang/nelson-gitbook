#import "../../nelson_help.typ": *

= sendEventToHTMLSource <graphics:2_graphics_objects.3_ui_controls.sendEventToHTMLSource>

Envoie un événement à la page d'un composant HTML.

== Syntaxe

- #raw("sendEventToHTMLSource(h, eventName)");
- #raw("sendEventToHTMLSource(h, eventName, eventData)");

== Argument d'entrée

/ h: un objet uihtml scalaire.
/ eventName: un vecteur de caractères ou une chaîne scalaire non vide : le nom de l'événement.
/ eventData: toute valeur encodable en JSON (par défaut : \[\]).

== Description

#strong[sendEventToHTMLSource(h, eventName, eventData)]; envoie un événement nommé depuis Nelson vers la page affichée par le composant uihtml #strong[h];.

 Dans la page, l'événement est reçu par un écouteur enregistré avec #strong[addEventListener(eventName, ...)]; sur l'objet passé à la fonction #strong[setup];. Les données sont disponibles dans le champ #strong[Data]; de l'événement reçu par l'écouteur.

 La fonction rend la main immédiatement : l'événement est mis en file d'attente et délivré lors de la prochaine mise à jour de la page. Les événements sont délivrés dans l'ordre de leur envoi.

 #strong[eventData]; transite en JSON, avec les mêmes conversions que #strong[jsonencode];.

 #strong[h]; doit être un unique objet uihtml, sinon l'erreur #strong[Nelson:sendEventToHTMLSource:invalidHandle]; est levée. Un nom d'événement qui n'est pas un texte non vide lève #strong[Nelson:sendEventToHTMLSource:invalidEventName];.

 Comme uihtml, cette fonction est disponible dans les bureaux WebView et WebAssembly.


== Exemple

La page affiche la valeur de chaque événement 'tick'.

``````matlab
f = uifigure();
page = ['<html><body><p id="out">waiting</p><script>', ...
  'function setup(h) {', ...
  '  h.addEventListener("tick", function (evt) {', ...
  '    document.getElementById("out").textContent = evt.Data.count;', ...
  '  });', ...
  '}</script></body></html>'];
h = uihtml(f, 'Position', [10 10 300 100], 'HTMLSource', page);
for k = 1:5
  sendEventToHTMLSource(h, 'tick', struct('count', k));
  pause(0.5);
end
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.uihtml>)[uihtml];, #nlink(<gui:uifigure>)[uifigure];, #nlink(<json:jsonencode>)[jsonencode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
