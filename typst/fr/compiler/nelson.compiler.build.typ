#import "nelson_help.typ": *

= nelson.compiler.build <compiler:nelson.compiler.build>

Construire un exécutable natif avec des options structurées.

== Syntaxe

- #raw("result = nelson.compiler.build(options)");
- #raw("nelson.compiler.build(options)");

== Argument d'entrée

/ options: Un objet scalaire nelson.compiler.BuildOptions. Aucun remplacement supplémentaire d'option n'est accepté.

== Argument de sortie

/ result: nelson.compiler.BuildResult contenant chemins produits, rapports de dépendances et empreinte de l'exécutable.

== Description

C'est le point d'entrée structure du module optionnel compiler. #strong[ncc(options)]; est équivalent. Utiliser ncc('options', ...) pour charger le module et construire la configuration.

 La construction analyse les dépendances, compile les fichiers .m applicatifs en bytecode .nbc, embarque code et données dans l'exécutable et sélectionne les dépendances du runtime. Un lanceur précompile est requis ; aucun compilateur C++ n'est nécessaire sur la machine de construction.

 Le fichier produit utilise le format natif de la plateforme hôte : .exe sous Windows et fichier exécutable sur les plateformes Unix prises en charge. Ce n'est pas une compilation croisée. NoConsole sélectionne le lanceur Windows sans console ; Mode sélectionne indépendamment les capacités graphiques.

 Avec #strong[RuntimeMode\='bundled'];, distribuer ensemble l'exécutable et le dossier .runtime voisin listes dans result.Files. Le runtime est sélectionné d'après les dépendances, sans copier sans restriction l'installation de développement. Les appels dynamiques et les graphiques peuvent nécessiter davantage de modules.

 Avec #strong[RuntimeMode\='installed'];, seul l'exécutable est produit. La machine destinataire doit disposer d'une installation correspondant a l'architecture et a l'empreinte du moteur requises. Le numéro de version seul ne suffit pas. La sélection accepté #strong[NELSONC\_RUNTIME\_ROOT]; et #strong[NELSON\_RUNTIME\_PATH]; ; consulter ncc pour les règles de recherche.

 Le dossier destination est créé si nécessaire. Un exécutable ou un dossier runtime cible existant est rejeté, sans écrasement. L'application déployée n'a plus besoin des fichiers sources d'entrée après assemblage.

 L'appel sans sortie construit aussi l'application. Verbose contrôle l'affichage des diagnostics. Le résultat n'est pas un installateur. Le packaging ne promet pas d'accélération des calculs ; le bytecode utilise le moteur d'exécution habituel.


== Exemple

Construire avec un runtime installé

``````matlab
options = ncc('options', 'app_entry.m', ...
  'RuntimeMode', 'installed', 'OutputDir', 'application-build');
result = nelson.compiler.build(options);
disp(result.Executable);
``````


== Voir aussi

#nlink(<modules_manager:ncc>)[ncc];, #nlink(<compiler:nelson.compiler.BuildOptions>)[nelson.compiler.BuildOptions];, #nlink(<compiler:nelson.compiler.BuildResult>)[nelson.compiler.BuildResult];, #nlink(<compiler:nelson.compiler.analyze>)[nelson.compiler.analyze];, #nlink(<compiler:compiler_standalone_tutorial>)[compiler\_standalone\_tutorial];.

// Auteur: Allan CORNET
