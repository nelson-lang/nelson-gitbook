#import "../../nelson_help.typ": *

= annotation textbox properties <graphics:2_graphics_objects.4_properties.nelson.graphics.annotation.textbox.properties>

Propriétés de l'annotation textbox.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour une annotation #strong[textbox];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[BackgroundColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB'.], 
  [#strong[BeingDeleted];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute lors d'un clic sur l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Children];], [les opérations de parentage mettent le vecteur à jour.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Color];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB'.], 
  [#strong[ContextMenu];], [associe le menu contextuel affiche au clic droit.], [Type: graphics object handle scalar. Valeurs prises en charge: handle vide ou handle d'objet menu contextuel.], 
  [#strong[CreateFcn];], [s'exécute lors de la création de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DeleteFcn];], [s'exécute lors de la suppression de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[EdgeColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[FaceAlpha];], [change la transparence du remplissage de l'annotation.], [Type: scalaire numérique. Valeurs prises en charge: valeur dans \[0,1\].], 
  [#strong[FitBoxToText];], [redimensionne les limites du textbox pour adapter le texte quand active.], [Type: valeur on\/off. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[FontAngle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'italic'.], 
  [#strong[FontName];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'.], 
  [#strong[FontSize];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[FontUnits];], [change la conversion de FontSize pour le texte rendu.], [Type: mot-clé texte. Valeurs prises en charge: 'points', 'inches', 'centimeters', 'normalized' ou 'pixels'.], 
  [#strong[FontWeight];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'.], 
  [#strong[HandleVisibility];], [contrôle si le handle de l'objet est listé par les recherches de handles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'callback', 'off'.], 
  [#strong[HitTest];], [contrôle si l'objet peut capturer les clics souris.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[HorizontalAlignment];], [aligne horizontalement le texte de l'annotation.], [Type: mot-clé texte. Valeurs prises en charge: 'left', 'center' ou 'right'.], 
  [#strong[Interpreter];], [change l'interprétation du balisage du texte d'annotation.], [Type: mot-clé texte. Valeurs prises en charge: 'tex', 'latex' ou 'none'.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LineStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'.], 
  [#strong[LineWidth];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0.], 
  [#strong[Margin];], [change l'espacement entre le texte du textbox et son contour.], [Type: scalaire numérique fini non négatif. Valeurs prises en charge: valeur supérieure ou égale à 0 en pixels.], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[PickableParts];], [contrôle quelles parties de l'objet peuvent capturer les clics souris.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Position];], [met à jour la position et la taille de l'annotation; les annotations de type ligne mettent aussi X et Y a jour.], [Type: vecteur numérique à quatre éléments. Valeurs prises en charge: \[x y width height\] pour les annotations de forme et textbox, ou \[xstart ystart dx dy\] pour les annotations de type ligne.], 
  [#strong[Rotation];], [fait pivoter l'annotation autour de son point d'ancrage.], [Type: scalaire numérique fini. Valeurs prises en charge: angle de rotation en degrés.], 
  [#strong[Selected];], [indique si l'objet est actuellement sélectionne.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [contrôle si les poignées de sélection sont dessinées quand l'objet est sélectionné.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[String];], [met à jour le contenu texte affiché.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire, tableau de chaînes ou tableau de cellules de vecteurs ligne de caractères.], 
  [#strong[Tag];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[Units];], [change l'interprétation des valeurs de position et convertit Position, X et Y.], [Type: mot-clé texte. Valeurs prises en charge: 'normalized', 'inches', 'centimeters', 'characters', 'points' ou 'pixels'.], 
  [#strong[UserData];], [met à jour l'état stocké de l'objet.], [Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: \[\], tableaux numériques, texte, cellules, structures ou handles.], 
  [#strong[VerticalAlignment];], [aligne verticalement le texte de l'annotation.], [Type: mot-clé texte. Valeurs prises en charge: 'top', 'middle' ou 'bottom'.], 
  [#strong[Visible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
)

== Exemple

Créer l'annotation et lister ses propriétés.

``````matlab
f = figure('Visible', 'off');
h = annotation(f, 'textbox', [0.2 0.2 0.3 0.2], 'String', 'note');
names = properties(h);
close(f)
``````


== Voir aussi

#nlink(<graphics:3_labels_styling.4_labels_annotations.annotation>)[annotation];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.
