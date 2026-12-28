#import "../../nelson_help.typ": *

= uihtml <graphics:2_graphics_objects.3_ui_controls.uihtml>

Crée un composant HTML.

== Syntaxe

- #raw("h = uihtml()");
- #raw("h = uihtml(parent)");
- #raw("h = uihtml(..., nomPropriete, valeurPropriete)");

== Argument d'entrée

/ parent: objet parent.
/ nomPropriete, valeurPropriete: paires nom-valeur.

== Argument de sortie

/ h: objet graphique.

== Description

#strong[h \= uihtml()]; crée un composant qui affiche une page HTML dans une figure et échange des données avec elle.

 #strong[uihtml fonctionne dans les bureaux WebView et WebAssembly.]; Les autres modes lèvent l'erreur #strong[Nelson:uihtml:webviewDesktopRequired];. En WebAssembly, fournissez le code HTML directement dans #strong[HTMLSource];. Le bureau WebView accepte aussi les fichiers HTML.

 #strong[HTMLSource]; accepte deux formes : du balisage HTML, ou le nom d'un fichier HTML (relatif ou absolu). La valeur est conservée telle quelle. Une URL n'est pas acceptée.

 La page doit définir une fonction globale #strong[setup]; prenant un argument. Elle s'exécute une fois le contenu chargé, puis à chaque fois que #strong[HTMLSource]; prend une valeur différente. Réaffecter la même valeur ne change rien.

 L'objet passé à #strong[setup]; porte la propriété #strong[Data];, les méthodes #strong[addEventListener]; et #strong[removeEventListener];, et la méthode #strong[sendEventToNelson(nom, données)];. Les pages écrites pour d'autres environnements nomment cette dernière méthode autrement et doivent être modifiées.

 La notification est asymétrique. Écrire #strong[Data]; depuis Nelson lève l'événement #strong[DataChanged]; dans la page et n'exécute #strong[pas]; #strong[DataChangedFcn];. L'écrire depuis la page exécute #strong[DataChangedFcn];, dont l'événement porte #strong[Data]; et #strong[PreviousData];, et n'est pas renvoyée vers la page. Écrire une valeur égale à la valeur courante ne notifie personne.

 #strong[Data]; transite en JSON dans les deux sens : une valeur revient donc telle que #strong[jsonencode]; puis #strong[jsondecode]; la laissent. Les entiers reviennent en double, les vecteurs ligne reviennent en colonne, #strong[datetime]; et #strong[categorical]; reviennent en texte, et les valeurs complexes ne peuvent pas être transmises.

 #strong[sendEventToHTMLSource]; envoie un événement nommé à la page, que celle-ci reçoit via #strong[addEventListener];. Un événement de la page parvient à Nelson via #strong[HTMLEventReceivedFcn];, dont l'événement porte #strong[HTMLEventName]; et #strong[HTMLEventData];. Les événements de la page sont délivrés dans l'ordre où elle les a envoyés.

 La page conserve son état lorsqu'elle est masquée, lorsque son onglet n'est pas sélectionné, et lors d'un changement de parent au sein du bureau. Déplacer une figure entre sa propre fenêtre et le bureau ancré n'en fait pas partie : la page change de document, elle est reconstruite et #strong[setup]; s'exécute à nouveau.

 Écrivez une page capable de se reconstruire. #strong[Data]; conserve sa valeur au travers d'une telle reconstruction : lisez-la dans #strong[setup]; et affichez à partir d'elle, plutôt que d'attendre #strong[DataChanged];, une notification qu'une page neuve a déjà manquée. Une page qui n'affiche que sur #strong[DataChanged]; revient vide, et rejouer la poignée de main ne la sauve pas : écrire la valeur déjà publiée ne notifie personne.


== Exemple

une page qui lit Data et répond par un événement

``````matlab

f = uifigure();
page = ['<html><body><p id="out">waiting</p><script>', ...
  'function setup(h) {', ...
  '  h.addEventListener("DataChanged", function () {', ...
  '    document.getElementById("out").textContent = JSON.stringify(h.Data);', ...
  '  });', ...
  '  h.sendEventToNelson("ready", {});', ...
  '}</script></body></html>'];
h = uihtml(f, 'Position', [10 10 400 200], 'HTMLSource', page);
h.HTMLEventReceivedFcn = @(src, evt) disp(evt.HTMLEventName);
h.Data = struct('temperature', 21.5);

``````


== Voir aussi

#nlink(<gui:uifigure>)[uifigure];, #nlink(<json:jsonencode>)[jsonencode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
