#import "nelson_help.typ": *

= nelson.ai.acp.permissionMode <ai:nelson.ai.acp.permissionMode>

Lit ou définit le mode de permission d'accès aux fichiers de l'assistant.

== Syntaxe

- #raw("mode = nelson.ai.acp.permissionMode()");
- #raw("mode = nelson.ai.acp.permissionMode(newMode)");

== Argument d'entrée

/ newMode: une chaîne de caractères : #strong[always\_ask];, #strong[auto]; ou #strong[full];. Une valeur non reconnue est ignorée.

== Argument de sortie

/ mode: une chaîne de caractères : le mode de permission effectif après l'appel.

== Description

#strong[nelson.ai.acp.permissionMode]; lit ou modifie la manière dont les demandes d'accès aux fichiers de l'assistant sont approuvées. Appelée sans argument, elle retourne le mode courant ; appelée avec un mode, elle le définit et retourne la valeur effective.

 Les modes sont :

 #strong[always\_ask]; : demander à chaque requête. C'est la valeur par défaut et la plus sûre.

 #strong[auto]; : autoriser automatiquement les requêtes sûres (lecture, liste, recherche) et ne demander que pour les requêtes risquées (écriture, édition, exécution, réseau).

 #strong[full]; : ne jamais demander, tout autoriser.

 Le mode s'applique à toute la session et est mémorisé entre les redémarrages dans le répertoire des préférences, de sorte qu'il est défini une fois plutôt qu'à chaque session. Le sélecteur de permission du pane de l'assistant lit et écrit cette valeur.


== Exemples

Lire le mode de permission courant.

``````matlab

mode = nelson.ai.acp.permissionMode()

``````

Autoriser automatiquement les requêtes sûres et ne demander que pour les risquées.

``````matlab

nelson.ai.acp.permissionMode('auto')

``````


== Voir aussi

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
