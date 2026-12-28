#import "nelson_help.typ": *

= nelson.compiler.BuildResult <compiler:nelson.compiler.BuildResult>

Consulter le résultat d'une construction applicative.

== Syntaxe

- #raw("result = nelson.compiler.build(options)");
- #raw("result = ncc(options)");
- #raw("result = nelson.compiler.BuildResult(report, options)");
- #raw("values = struct(result)");

== Argument d'entrée

/ report: Structure scalaire contenant Exécutable, RuntimeDirectory, DependencyPlan, RuntimePlan, Manifest et SHA256.
/ options: Objet scalaire nelson.compiler.BuildOptions.

== Argument de sortie

/ result: Résultat scalaire avec propriétés en lecture seule.

== Description

Obtenir normalement ce résultat avec #strong[ncc(options)]; ou #strong[nelson.compiler.build(options)];. Le constructeur encapsule un rapport existant : il ne construit rien, ne vérifie pas les fichiers et n'authentifie pas leur contenu.

 #strong[BuildType]; : standaloneApplication, ou standaloneWindowsApplication lorsque options.NoConsole vaut true.

 #strong[Files]; : cellule de chemins à distribuer, contenant Exécutable et, en mode bundled, RuntimeDirectory. Ce n'est ni un inventaire récursif ni un installateur.

 #strong[Exécutable]; : chemin absolu de l'exécutable natif. #strong[RuntimeDirectory]; : dossier runtime voisin, ou vide en mode installed. Déplacer ensemble l'exécutable bundled et son dossier runtime sans les renommer.

 #strong[Options]; : copie valeur de la configuration. Les modifications ultérieures des options de l'appelant ne modifient pas le résultat.

 #strong[DependencyPlan]; : analyse des dépendances applicatives résolues. #strong[RuntimePlan]; : besoins du runtime et inventaire des fichiers sélectionnés en mode bundled. Ces informations permettent de comprendre les modules et fichiers inclus.

 #strong[Manifest]; : manifeste applicatif embarque décrivant les entrées de l'archive et les besoins du runtime. #strong[SHA256]; : empreinte de l'exécutable produit, pas une signature d'éditeur.

 #strong[struct(result)]; convertit le résultat en structure scalaire, y compris Options. Le rapport peut contenir des chemins absolus de la machine de construction ; les examiner avant publication. Ce résultat décrit le paquet applicatif actuel, pas un installateur.

 Lorsque Options.EmbedArchive vaut false, Files contient aussi l'archive .nca entre l'exécutable et l'éventuel dossier runtime. SHA256 reste l'empreinte de l'exécutable ; l'intégrité de l'archive est vérifiée au lancement.


== Exemple

Consulter une construction

``````matlab
options = ncc('options', 'app_entry.m', 'OutputDir', 'application-build');
result = ncc(options);
disp(result.Files);
disp(result.RuntimePlan);
text = jsonencode(struct(result));
``````


== Voir aussi

#nlink(<compiler:nelson.compiler.BuildOptions>)[nelson.compiler.BuildOptions];, #nlink(<compiler:nelson.compiler.build>)[nelson.compiler.build];, #nlink(<compiler:compiler_standalone_tutorial>)[compiler\_standalone\_tutorial];.

// Auteur: Allan CORNET
