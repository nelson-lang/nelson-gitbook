#import "nelson_help.typ": *

= demo <webview:demo>

Parcourir les exemples des modules Nelson et des toolboxes externes charges.

== Syntaxe

- #raw("demo()");

== Description

#strong[demo]; ouvre la galerie d'exemples. Un nouvel appel actualise le catalogue et remet au premier plan la fenêtre existante.

 La galerie liste les exemples de chaque module charge, les modèles et scripts NFlow (un modèle NFlow s'ouvre dans l'éditeur de schémas-blocs) et les exemples des toolboxes externes. Exécuter un exemple laisse la galerie ouverte : plusieurs démonstrations peuvent être enchaînées.

 Sur le bureau, la galerie est une fenêtre séparée. Dans le bureau web, #strong[demo]; l'affiche comme un panneau #strong[Exemples]; ancre à cote de la fenêtre de commande (Aide \> Exemples ouvre le même panneau) : une seule fenêtre de navigateur suffit. NFlow affiche la même galerie dans son volet Fichier \> Exemples.

 Un module charge apparaît lorsque son manifeste #strong[examples\/index.json]; est validé. Chaque entrée fournit un chemin relatif vers un script #strong[.m];, un titre et une description ; les étiquettes et prérequis facultatifs servent au filtrage et a la préparation.

 #strong[title]; et #strong[description]; acceptent soit une chaîne, soit un objet contenant des chaînes non vides #strong[en\_US]; et\/ou #strong[fr\_FR];. Si la langue courante manque, l'autre langue prise en charge sert de repli.

 

#table(
  columns: 2,
  [Prérequis], [Signification], 
  [gui], [Bureau graphique ou backend graphique.], 
  [network], [Accès réseau a la ressource utilisée par le script.], 
  [credentials], [Données d'authentification fournies par l'utilisateur.], 
  [compiler], [Compilateur de code natif configuré.], 
  [mpi], [Environnement d'exécution et lanceur MPI.], 
  [windows], [Système d'exploitation Windows.], 
  [python], [Installation Python compatible.], 
  [julia], [Installation Julia compatible.], 
  [audio-input], [Périphérique d'entrée audio disponible.], 
  [audio-output], [Périphérique de sortie audio disponible.], 
  [external-application], [Application ou service local extérieur a Nelson.], 
)

== Exemple

Ouvrir ou actualiser la galerie d'exemples.

``````matlab
demo()
``````


== Voir aussi

#nlink(<webview:web>)[web];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
