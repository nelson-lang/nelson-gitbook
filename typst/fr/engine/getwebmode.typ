#import "nelson_help.typ": *

= getwebmode <engine:getwebmode>

Renvoie le mode de lancement effectif de Nelson WebView.

== Syntaxe

- #raw("mode = getwebmode()");

== Argument de sortie

/ mode: #strong['webview'];, #strong['server'];, #strong['browser']; ou #strong['none'];.

== Description

#strong[getwebmode()]; indique comment le bureau Nelson WebView courant a effectivement été lancé. La fonction renvoie #strong['none']; en dehors d'un lancement web actif.

 En WebAssembly, la fonction renvoie #strong['browser']; dans un navigateur web et #strong['none']; lors d'un lancement en ligne de commande sous Node.js.


== Exemple

``````matlab
getwebmode()
``````


== Voir aussi

#nlink(<engine:getnelsonmode>)[getnelsonmode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
