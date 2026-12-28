#import "nelson_help.typ": *

= preferences <preferences:preferences>

Ouvre la boîte de dialogue Préférences.

== Syntaxe

- #raw("preferences()");
- #raw("preferences(page)");

== Argument d'entrée

/ page: un vecteur de caractères ou une chaîne scalaire : le nom de la page à afficher en premier, par exemple 'General', 'Fonts', 'Command Window' ou 'Editor' avec une interface en anglais.

== Description

#strong[preferences()]; ouvre la boîte de dialogue Préférences du bureau Nelson. Elle permet de modifier le thème, l'apparence, les polices, les options de la fenêtre de commande et les réglages de l'éditeur. La boîte de dialogue est modale : Nelson attend sa fermeture.

 #strong[preferences(page)]; ouvre la boîte de dialogue sur la page indiquée. Le nom est comparé aux titres des pages affichés dans la boîte de dialogue (dans la langue courante), sans tenir compte de la casse, des espaces, des tirets bas et des traits d'union. Si aucune page ne correspond, la première page est affichée.

 Ces réglages sont ceux du bureau. Ce ne sont pas les valeurs gérées par #strong[getpref]; et #strong[setpref];.

 La boîte de dialogue nécessite l'interface graphique. Dans une version sans interface graphique, une erreur est levée ; dans une session Nelson sans application de bureau, l'appel ne fait rien.


== Exemple

Ouvre la boîte de dialogue Préférences sur la page de l'éditeur.

``````matlab
preferences('Editor')
``````


== Voir aussi

#nlink(<core:prefdir>)[prefdir];, #nlink(<gui:lookandfeel>)[lookandfeel];, #nlink(<preferences:getpref>)[getpref];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
