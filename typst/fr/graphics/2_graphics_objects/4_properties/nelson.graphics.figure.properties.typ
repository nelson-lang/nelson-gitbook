#import "../../nelson_help.typ": *

= figure properties <graphics:2_graphics_objects.4_properties.nelson.graphics.figure.properties>

Propriétés de l'objet graphique figure.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[figure];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Alphamap];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: vecteur numérique fini. Valeurs prises en charge: valeurs alpha numériques dans \[0,1\].], 
  [#strong[AutoResizeChildren];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[BeingDeleted];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement bouton souris.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Children];], [les opérations de parentage mettent le vecteur à jour.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Clipping];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[CloseRequestFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Color];], [couleur de fond de la figure. Par défaut : gris clair \[0.94 0.94 0.94\] (thème clair). Les exports (saveas) utilisent un fond blanc tant que InvertHardcopy vaut 'on'.], [Type: color value. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB'.], 
  [#strong[Colormap];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans \[0,1\].], 
  [#strong[ContextMenu];], [attache le menu utilisé par les actions de clic contextuel.], [Type: graphics object handle scalar. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute lors de la création de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[CurrentAxes];], [change la cible de figure utilisée par les commandes de trace qui opèrent sur les axes courants.], [Type: handle graphique d'axes. Valeurs prises en charge: axes ou axes polaires enfant de la figure, ou handle graphique vide.], 
  [#strong[CurrentCharacter];], [rapporte l'état d'entrée clavier pour la figure courante.], [Type: valeur texte d'un caractère. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire contenant le dernier caractère, ou texte vide.], 
  [#strong[CurrentObject];], [rapporte l'objet actuellement cible par l'interaction de figure.], [Type: handle graphique. Valeurs prises en charge: handle de l'objet enfant sous le pointeur ou cible d'interaction courante, ou handle graphique vide.], 
  [#strong[CurrentPoint];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[DeleteFcn];], [s'exécute lors de la suppression de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DevicePixelRatio];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[DockControls];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[DrawLater];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[FileName];], [stocke le chemin de fichier associé à une figure persistée ou chargée.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide.], 
  [#strong[GraphicsSmoothing];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[Icon];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: text scalar, image array, or empty array. Valeurs prises en charge: \[\], chemin d'image ou données image.], 
  [#strong[InnerPosition];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[IntegerHandle];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[InvertHardcopy];], ['on' (par défaut) : saveas exporte la figure avec un fond blanc quelle que soit sa couleur. 'off' : l'export conserve la couleur de fond affichée.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[KeyPressFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[KeyReleaseFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[MenuBar];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'figure', 'auto'.], 
  [#strong[Name];], [met à jour le nom de l'objet affiché par les fenêtres, gestionnaires ou l'inspection d'objet.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide.], 
  [#strong[NextPlot];], [choisit comment la prochaine commande graphique réutilise ou réinitialise les enfants.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'add', 'replace', 'replacechildren', 'replaceall', 'new'.], 
  [#strong[Number];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[NumberTitle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[OuterPosition];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[PaperOrientation];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'vertical', 'horizontal'.], 
  [#strong[PaperPosition];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[PaperPositionMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[PaperSize];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[PaperType];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'usletter', 'a4', 'a3', 'a5', 'b4', 'b5', 'tabloid' ou 'legal'.], 
  [#strong[PaperUnits];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'.], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[Pointer];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'arrow', 'crosshair', 'ibeam', 'watch', 'topl', 'topr', 'botl', 'botr', 'circle', 'cross', 'fleur', 'left', 'right', 'top', 'bottom', 'custom'.], 
  [#strong[PointerShapeCData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[PointerShapeHotSpot];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[Position];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[Renderer];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'opengl', 'painters'.], 
  [#strong[RendererMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Resize];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[SelectionHighlight];], ['off' masque le cadre dessine autour de l'axes sous le pointeur pour tous les axes de la figure ; les gestes de navigation restent disponibles.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[Scrollable];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[SelectionType];], [dernier appui de bouton souris, défini avant l'exécution de WindowButtonDownFcn: 'normal' pour un clic gauche, 'extend' pour maj-gauche ou le bouton du milieu, 'alt' pour ctrl-gauche ou le bouton droit, 'open' pour un double clic.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'extend', 'alt', 'open'.], 
  [#strong[SizeChangedFcn];], [s'exécute quand la taille de la zone de dessin change, avant le retour de l'instruction qui a redimensionné la figure ; une fois à la création s'il est passé au constructeur, une fois quand une figure invisible est affichée, jamais tant que AutoResizeChildren vaut 'on'.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Tag];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet.], 
  [#strong[Theme];], [renvoie l'objet de thème graphique actif; l'affectation de 'light' ou 'dark' met à jour le rendu au prochain rafraîchissement graphique.], [Type: objet de thème graphique en lecture, chaîne scalaire ou vecteur ligne de caractères en écriture. Valeurs prises en charge en affectation: 'light', 'dark'.], 
  [#strong[ThemeChangedFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[ThemeMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ToolBar];], ['none' masque les outils de navigation et la barre de détails du trace, dans la fenêtre native et dans le panneau figure web ; les gestes souris et les raccourcis clavier restent disponibles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'figure', 'auto'.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[Units];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'.], 
  [#strong[UserData];], [met à jour l'état stocké de l'objet.], [Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: \[\], tableaux numériques, texte, cellules, structures ou handles.], 
  [#strong[Visible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[WindowButtonDownFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowButtonMotionFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowButtonUpFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowKeyPressFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowKeyReleaseFcn];], [le système d'événements graphiques l'invoque pour l'événement associé.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowScrollWheelFcn];], [le système d'événements graphiques l'invoque pour l'événement associé ; une fois défini, il remplace le zoom intègre des axes a la molette.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[WindowState];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'minimized', 'maximized', 'fullscreen'.], 
  [#strong[WindowStyle];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'modal', 'docked'.], 
)

== Exemple

Créer l'objet graphique et lister ses propriétés.

``````matlab
h = figure('Visible', 'off');
names = properties(h);
close(h)
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [Page de propriétés ajoutée.],
)

// Auteur: Allan CORNET
