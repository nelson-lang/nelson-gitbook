# nelson.compiler.BuildResult

Consulter le résultat d'une construction applicative.

## 📝 Syntaxe

- result = nelson.compiler.build(options)
- result = ncc(options)
- result = nelson.compiler.BuildResult(report, options)
- values = struct(result)

## 📥 Argument d'entrée

- report - Structure scalaire contenant Exécutable, RuntimeDirectory, DependencyPlan, RuntimePlan, Manifest et SHA256.
- options - Objet scalaire nelson.compiler.BuildOptions.

## 📤 Argument de sortie

- result - Résultat scalaire avec propriétés en lecture seule.

## 📄 Description


Obtenir normalement ce résultat avec <b>ncc(options)</b> ou <b>nelson.compiler.build(options)</b>. Le constructeur encapsule un rapport existant : il ne construit rien, ne vérifie pas les fichiers et n'authentifie pas leur contenu. 

<b>BuildType</b> : standaloneApplication, ou standaloneWindowsApplication lorsque options.NoConsole vaut true. 

<b>Files</b> : cellule de chemins à distribuer, contenant Exécutable et, en mode bundled, RuntimeDirectory. Ce n'est ni un inventaire récursif ni un installateur. 

<b>Exécutable</b> : chemin absolu de l'exécutable natif. <b>RuntimeDirectory</b> : dossier runtime voisin, ou vide en mode installed. Déplacer ensemble l'exécutable bundled et son dossier runtime sans les renommer. 

<b>Options</b> : copie valeur de la configuration. Les modifications ultérieures des options de l'appelant ne modifient pas le résultat. 

<b>DependencyPlan</b> : analyse des dépendances applicatives résolues. <b>RuntimePlan</b> : besoins du runtime et inventaire des fichiers sélectionnés en mode bundled. Ces informations permettent de comprendre les modules et fichiers inclus. 

<b>Manifest</b> : manifeste applicatif embarque décrivant les entrées de l'archive et les besoins du runtime. <b>SHA256</b> : empreinte de l'exécutable produit, pas une signature d'éditeur. 

<b>struct(result)</b> convertit le résultat en structure scalaire, y compris Options. Le rapport peut contenir des chemins absolus de la machine de construction ; les examiner avant publication. Ce résultat décrit le paquet applicatif actuel, pas un installateur. 

Lorsque Options.EmbedArchive vaut false, Files contient aussi l'archive .nca entre l'exécutable et l'éventuel dossier runtime. SHA256 reste l'empreinte de l'exécutable ; l'intégrité de l'archive est vérifiée au lancement.

## 💡 Exemple

Consulter une construction

```matlab
options = ncc('options', 'app_entry.m', 'OutputDir', 'application-build');
result = ncc(options);
disp(result.Files);
disp(result.RuntimePlan);
text = jsonencode(struct(result));
```


## 🔗 Voir aussi

[nelson.compiler.BuildOptions](../compiler/nelson.compiler.BuildOptions.md), [nelson.compiler.build](../compiler/nelson.compiler.build.md), [compiler_standalone_tutorial](../compiler/compiler_standalone_tutorial.md).
<!--
## 👤 Auteur

Allan CORNET
-->
