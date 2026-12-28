#import "../../nelson_help.typ": *

= groot properties <graphics:2_graphics_objects.4_properties.nelson.graphics.groot.properties>

Propriétés de l'objet graphique groot.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[groot];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[CallbackObject];], [rapporte le contexte d'exécution de callback.], [Type: handle graphique. Valeurs prises en charge: handle de l'objet dont le callback s'exécute, ou handle graphique vide hors exécution de callback.], 
  [#strong[Children];], [les opérations de parentage mettent le vecteur à jour.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[CommandWindowSize];], [rapporte la taille de la fenêtre de commande utilisée pour la mise en page de l'affichage.], [Type: vecteur numérique à deux éléments en lecture seule. Valeurs prises en charge: \[colonnes lignes\] en caractères.], 
  [#strong[CurrentFigure];], [change ou rapporte la figure courante racine utilisée par les commandes de trace.], [Type: handle graphique de figure. Valeurs prises en charge: handle de la figure courante, ou handle graphique vide si aucune figure courante n'existe.], 
  [#strong[FixedWidthFontName];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'.], 
  [#strong[Format];], [rapporte le format d'affichage numérique courant.], [Type: chaîne scalaire en lecture seule. Valeurs prises en charge: 'short', 'long', 'shortE', 'longE', 'shortG', 'longG', 'shortEng', 'longEng', '+', 'bank', 'hex', 'rational'.], 
  [#strong[FormatSpacing];], [rapporte l'espacement de lignes courant utilise lors de l'affichage.], [Type: chaîne scalaire en lecture seule. Valeurs prises en charge: 'loose', 'compact'.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[MonitorPositions];], [rapporte le rectangle de l'écran principal, relu à chaque interrogation (changements d'échelle ou de résolution compris).], [Type: vecteur numérique à quatre éléments (lecture seule). Valeurs prises en charge: \[left bottom width height\] dans les Units de la racine ; en pixels, pixels logiques (1 pixel \= 1\/96 pouce).], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[PointerLocation];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[ScreenDepth];], [rapporte la profondeur de couleur d'écran utilisée par le code d'affichage graphique.], [Type: scalaire numérique. Valeurs prises en charge: profondeur positive en bits rapportée par l'affichage.], 
  [#strong[ScreenPixelsPerInch];], [rapporte la résolution logique utilisée pour convertir les pixels en pouces, centimetres et points.], [Type: scalaire numérique fini. Valeurs prises en charge: 96, quels que soient l'écran et l'échelle d'affichage.], 
  [#strong[ScreenSize];], [rapporte le rectangle de l'écran principal utilisé pour placer les figures, relu à chaque interrogation.], [Type: vecteur numérique à quatre éléments (lecture seule). Valeurs prises en charge: \[left bottom width height\] dans les Units de la racine ; en pixels, pixels logiques (1 pixel \= 1\/96 pouce) : un écran 1920x1080 a l'échelle 125 % rapporte \[1 1 1536 864\], et ses figures un DevicePixelRatio de 1.25.], 
  [#strong[ShowHiddenHandles];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[Tag];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[Units];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'.], 
  [#strong[UserData];], [met à jour l'état stocké de l'objet.], [Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: \[\], tableaux numériques, texte, cellules, structures ou handles.], 
)

== Exemple

Créer l'objet graphique et lister ses propriétés.

``````matlab
h = groot();
names = properties(h)
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.groot>)[groot];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [--], [Page de propriétés ajoutée.],
)

// Auteur: Allan CORNET
