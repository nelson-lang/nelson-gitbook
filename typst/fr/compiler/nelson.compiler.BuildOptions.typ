#import "nelson_help.typ": *

= nelson.compiler.BuildOptions <compiler:nelson.compiler.BuildOptions>

Configurer la construction d'une application native.

== Syntaxe

- #raw("options = nelson.compiler.BuildOptions(AppFile)");
- #raw("options = nelson.compiler.BuildOptions(AppFile, Name, Value, ...)");
- #raw("options = nelson.compiler.BuildOptions(AppFile, settings)");
- #raw("values = struct(options)");

== Argument d'entrée

/ AppFile: Fichier .m d'entrée existant : vecteur ligne de caractères ou string scalaire.
/ settings: Structure scalaire contenant les noms et valeurs des options prises en charge.

== Argument de sortie

/ options: Objet valeur scalaire avec propriétés modifiables et validées.

== Description

Charger le module optionnel compiler, par exemple avec #strong[ncc('--help')];. #strong[ncc('options', AppFile, ...)]; le charge et construit ce même objet. Le constructeur valide les options sans produire d'exécutable.

 Les noms complets sont insensibles à la casse. Les noms inconnus et le remplacement de AppFile dans settings sont rejetés. Les affectations ultérieures sont aussi validées. Les textes acceptent un vecteur ligne de caractères ou un string scalaire ; les options logiques acceptent true, false, les nombres zéro ou un, et les textes on ou off.

 #strong[AppFile]; : script ou fonction d'entrée existant. Les chemins relatifs sont ancrés au dossier courant lors de leur affectation. Les motifs AdditionalFiles sont développés lors de l'analyse ou de la construction, sans figer leur contenu au moment de la configuration.

 #strong[ExecutableName]; : par défaut, nom du fichier d'entrée sans extension. Il doit être un identifiant. Les noms de périphériques Windows sont rejetés sous Windows. Ne pas ajouter .exe.

 #strong[ExecutableVersion]; : #strong[1.0.0.0]; par défaut. Un a quatre composants décimaux entre 0 et 65535 ; les composants finaux omis valent zéro. Par exemple, 2.0 devient 2.0.0.0. Sous Windows, cette option renseigne les versions natives du fichier et du produit. Ailleurs, la valeur est validée sans écriture de ressources Windows.

 Le texte de version est limité à 23 caractères, séparateurs compris.

 #strong[OutputDir]; : par défaut, ExecutableName suivi de #strong[standaloneApplication];, relatif au dossier de construction de l'objet. Modifier ExecutableName ensuite ne modifie pas OutputDir. Un dossier existant peut être utilisé, mais l'exécutable et le dossier runtime cibles ne doivent pas déjà exister.

 #strong[AdditionalFiles]; : cellule vide par défaut. Fichier, dossier récursif, motif de fichiers, tableau de strings ou cellule de chemins textuels. Inclure ainsi les ressources et le code résolu dynamiquement que l'analyse statique ne peut pas déduire.

 #strong[AutoDetectDataFiles]; : true par défaut. Inclut les références de données reconnues et résolues statiquement. False désactive cette détection, sans retirer les AdditionalFiles explicites.

 #strong[CustomHelpTextFile]; : vide par défaut. Fichier texte existant optionnel, affiché par l'option --help de l'application déployée.

 #strong[Mode]; : #strong[auto]; par défaut, #strong[cli]; ou #strong[gui];. Sélectionne les capacités du runtime ; gui inclut le support graphique. #strong[NoConsole]; : false par défaut ; true sélectionne une application Windows sans console et est rejeté sur les autres plateformes. Cette option est indépendante de Mode, n'active pas les graphiques et ne redirige pas la sortie vers un journal.

 #strong[RuntimeMode]; : #strong[bundled]; par défaut, copie le runtime sélectionne à cote de l'exécutable ; #strong[installed]; réutilise une installation compatible sans copier de runtime. #strong[Verbose]; : false par défaut ; affiche les détails de construction.

 Les options sont des objets valeur. Modifier une copie ne change pas l'original. #strong[struct(options)]; retourne toutes les propriétés. Pour reconstruire l'objet, passer values.AppFile en premier argument et retirer AppFile de la structure settings.

 #strong[RuntimeLogFile]; : vide par défaut (désactive). Un nom non vide active un journal UTF-8 en ajout contenant l'initialisation du runtime, les sorties standard et d'erreur, sans supprimer l'affichage console. Les chemins relatifs sont résolus à cote de l'exécutable, pas dans le dossier appelant. Le dossier parent doit exister et être accessible en écriture ; les variables d'environnement ne sont pas développées. Une erreur d'ouverture ou de fin d'écriture renvoie le code 2, sauf si l'application a déjà échoue. Les flux et processus concurrents peuvent entrelacer leurs blocs ; les lignes complètes et l'ordre global ne sont pas garantis. La capture conserve les caractères UTF-8 incomplets jusqu'a la lecture suivante avant de les ajouter. Une sortie mal formée ou tronquée est conservée en octets bruts. L'ajout partage sur un système de fichiers réseau dépend de ce système. Les entrées-sorties du journal ne sont activés que sur demande ; sous Windows, le runtime doit proposer l'interface de capture.

 #strong[ExecutableIcon]; est vide par défaut. Sous Windows, choisir une image existante pour remplacer l'icône native pendant la construction. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour les formats, la transparence, les tailles et les limites de plateforme. La forme commande est #strong[--exécutable-icon image];.

 #strong[EmbedArchive]; vaut true par défaut. False correspond à #strong[-C]; ou #strong[--external-archive]; et produit un .nca adjacent à distribuer avec l'exécutable, dans les deux modes de runtime. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour les contrôles d'intégrité, le renommage et les limites.

 #strong[TreatInputsAsNumeric]; (false par défaut) active une conversion unique des arguments de fonction par la builtin str2double. Les formes de commande sont #strong[-n]; et #strong[--numeric-inputs];. Le texte invalide donne NaN, aucun argument n'est exécuté comme du code et argv('user') conserve le texte original. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour les valeurs prises en charge et le runtime requis.

 #strong[SupportPackages]; vaut {'autodetect'} par défaut. Utiliser 'none' ou les noms de paquets nmm enregistrés pour filtrer les dépendances a la construction. L'option de commande repetable est #strong[--support-package nom];. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour les exclusions, les conflits avec les fichiers explicites et les limites.


== Exemple

Configurer sans construire

``````matlab
ncc('--help');
entry = fullfile(modulepath('compiler'), 'examples', 'standalone', 'app_entry.m');
options = nelson.compiler.BuildOptions(entry, 'RuntimeMode', 'installed');
options.ExecutableVersion = '2.0';
values = struct(options);
copy = nelson.compiler.BuildOptions(values.AppFile, rmfield(values, 'AppFile'));
``````


== Voir aussi

#nlink(<modules_manager:ncc>)[ncc];, #nlink(<compiler:nelson.compiler.build>)[nelson.compiler.build];, #nlink(<compiler:nelson.compiler.analyze>)[nelson.compiler.analyze];, #nlink(<compiler:compiler_standalone_tutorial>)[compiler\_standalone\_tutorial];.

// Auteur: Allan CORNET
