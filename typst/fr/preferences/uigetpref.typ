#import "nelson_help.typ": *

= uigetpref <preferences:uigetpref>

Pose une question dans une boîte de dialogue capable de mémoriser la réponse.

== Syntaxe

- #raw("pval = uigetpref(group, pref, title, question, pref_choices)");
- #raw("pval = uigetpref(group, pref, title, question, pref_choices, Name, Value)");
- #raw("[pval, tf] = uigetpref(...)");

== Argument d'entrée

/ group: un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
/ pref: un vecteur de caractères ou une chaîne scalaire : le nom de la préférence. Ce doit être un nom de variable valide.
/ title: un vecteur de caractères ou une chaîne scalaire : le titre de la boîte de dialogue.
/ question: un vecteur de caractères, un tableau de chaînes ou un tableau de cellules de vecteurs de caractères : le texte de la question. Plusieurs éléments sont affichés sur des lignes séparées, et un caractère '|' commence aussi une nouvelle ligne.
/ pref\_choices: les boutons qui répondent à la question. Soit un tableau de chaînes ou un tableau de cellules de vecteurs de caractères contenant les libellés des boutons, soit un vecteur de caractères avec des libellés séparés par '|' (par exemple 'Yes|No'), soit un tableau de cellules ou de chaînes 2xN dont la première ligne contient les valeurs à enregistrer et la seconde les libellés des boutons associés. Sans seconde ligne, la valeur de chaque bouton est son libellé.
/ 'CheckboxState': état initial de la case à cocher : un scalaire logique ou numérique, ou 'on'\/'off', 'true'\/'false'. Par défaut : non cochée.
/ 'CheckboxString': un vecteur de caractères : le libellé de la case à cocher. Par défaut : 'Do not show this dialog again.' (traduit dans la langue courante).
/ 'ExtraOptions': un vecteur de caractères, un tableau de chaînes ou un tableau de cellules de vecteurs de caractères : les libellés de boutons supplémentaires. Leur réponse est retournée mais jamais enregistrée.
/ 'DefaultButton': un vecteur de caractères : le libellé du bouton par défaut, retourné en minuscules si la boîte de dialogue est fermée sans bouton. Par défaut : le libellé du premier bouton.
/ 'HelpString': un vecteur de caractères : le libellé d'un bouton d'aide. Aucun bouton d'aide n'est affiché s'il est vide (par défaut).
/ 'HelpFcn': la fonction de rappel du bouton d'aide : un vecteur de caractères évalué comme une commande, un pointeur de fonction appelé sans argument, ou un tableau de cellules {fcn, arg1, ...}. Par défaut : doc sur 'HelpTopic'. Les erreurs de la fonction de rappel sont ignorées.
/ 'HelpTopic': un vecteur de caractères : le sujet ouvert par la fonction d'aide par défaut. Par défaut : 'uigetpref'.
/ 'DialogProps': une structure de propriétés de figure pour la boîte de dialogue : acceptée pour compatibilité, non utilisée.

== Argument de sortie

/ pval: la réponse en minuscules : la valeur enregistrée de la préférence, la valeur du bouton cliqué, ou le libellé du bouton supplémentaire cliqué. Une valeur enregistrée qui n'est pas du texte est retournée telle quelle.
/ tf: un logique : true si la boîte de dialogue a été affichée, false si la valeur enregistrée a été retournée sans poser la question.

== Description

#strong[uigetpref]; affiche une boîte de dialogue avec une question, des boutons et une case à cocher. Lorsque l'utilisateur clique sur l'un des boutons de #strong[pref\_choices]; avec la case cochée, la valeur de ce bouton est enregistrée dans la préférence #strong[pref]; du groupe #strong[group];. Les appels suivants retournent alors directement cette valeur, sans afficher la boîte de dialogue, et #strong[tf]; vaut #strong[false];.

 La valeur est enregistrée telle qu'elle est donnée dans #strong[pref\_choices];, et #strong[pval]; est toujours retourné en minuscules, y compris pour une réponse enregistrée.

 La boîte de dialogue est affichée si la préférence n'existe pas, ou si sa valeur est exactement le vecteur de caractères #strong['ask']; (une autre casse comme #strong['ASK']; est retournée comme réponse enregistrée). Une préférence absente est d'abord créée avec la valeur #strong['ask'];. Avant l'ouverture, la préférence est enregistrée dans une liste, afin que #strong[uisetpref('clearall')]; puisse la réinitialiser plus tard.

 Si la boîte de dialogue est fermée sans cliquer sur un bouton, #strong[pval]; est le libellé du bouton par défaut en minuscules, et l'état initial de la case décide s'il est enregistré. Un clic sur un bouton #strong[ExtraOptions]; retourne son libellé en minuscules et n'enregistre rien, même si la case est cochée.

 Si #strong[HelpString]; n'est pas vide, un bouton d'aide est affiché. Un clic ferme la boîte de dialogue, exécute #strong[HelpFcn];, puis réaffiche la boîte de dialogue avec le même état de la case.

 Toutes les entrées sont vérifiées avant la lecture de la réponse enregistrée : un appel invalide lève donc une erreur même si la boîte de dialogue ne serait pas affichée, et ne modifie pas les préférences. Les noms des arguments nom-valeur ne tiennent pas compte de la casse et doivent être donnés par paires. Un nom inconnu lève une erreur.

 La boîte de dialogue nécessite l'interface graphique. Dans une version sans interface graphique, une erreur est levée lorsque la boîte de dialogue doit être affichée. Utilisez #strong[getpref]; ou #strong[setpref]; pour lire ou modifier la réponse enregistrée sans boîte de dialogue.


== Exemple

Demande une confirmation avant de fermer et permet à l'utilisateur de garder sa réponse.

``````matlab
[answer, shown] = uigetpref('myToolboxDemo', 'closeConfirm', ...
  'Close', {'Do you want to close the session?', 'Unsaved data will be lost.'}, ...
  {'close', 'keep'; 'Close', 'Keep open'}, ...
  'DefaultButton', 'Keep open', 'ExtraOptions', 'Cancel', ...
  'HelpString', 'Help', 'HelpFcn', @() doc('uigetpref'))
% Ask again on the next call
setpref('myToolboxDemo', 'closeConfirm', 'ask');
rmpref('myToolboxDemo');
``````


== Voir aussi

#nlink(<preferences:uisetpref>)[uisetpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<gui:questdlg>)[questdlg];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
