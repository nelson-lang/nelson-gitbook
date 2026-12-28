#import "nelson_help.typ": *

= compiler.build.Results <compiler:compiler.build.Results>

Inspecter une construction autonome terminée.

== Syntaxe

- #raw("result = compiler.build.standaloneApplication(options)");
- #raw("result = compiler.build.standaloneWindowsApplication(options)");

== Description

Les fonctions de construction renvoient cet objet après publication réussie des sorties. L'obtenir depuis une construction plutôt que l'instancier directement. Ses propriétés publiques sont en lecture seule.

 BuildType vaut standaloneApplication ou standaloneWindowsApplication. Files est un vecteur colonne de cellules contenant l'exécutable, puis le fichier .nca lorsque EmbedArchive vaut false, puis readme.txt à distribuer a l'utilisateur, pas un inventaire récursif du runtime ou des métadonnées de construction.

 IncludedSupportPackages liste les packages nmm enregistrés dont des fichiers ont réellement été retenus. Les packages inutilises ne sont pas indiqués. Une ancienne version enregistrée explicitement active est reconnue. Cet inventaire des origines des fichiers ne signifie pas que tout le package est copié ou que son loader est exécuté.

 Options est une copie valeur de compiler.build.StandaloneApplicationOptions. RuntimeDependencies est un objet compiler.runtime.Dependencies contenant les exigences en fichiers du runtime sélectionne.

 La construction ne distribue pas de runtime et ne crée pas d'installateur. L'exécutable requiert un runtime installé compatible. Le résultat décrit l'état au build ; modifier ou supprimer ensuite des fichiers ne l'actualise pas.

 Les tables de dépendances contiennent des chemins sources absolus de la machine de build. Relire les rapports avant partage. Les empreintes vérifient l'intégrité, pas l'identité de l'éditeur.

 buildresult.json est aussi écrit dans OutputDir. Son schéma Nelson versionne contient les noms des artefacts relatifs à ce dossier, leurs empreintes SHA256, l'identité du runtime et son inventaire complet. Il ne sérialise pas les paramètres AppFile et OutputDir, mais conserve les chemins absolus des sources runtime pour leur vérification ultérieure. Ce n'est ni un runtime portable, ni une signature, ni un format de rapport externe. Ne pas modifier son contenu. compiler.package.installer utilise les résultats ou rapports pour installer une application Windows ou Linux. compiler.runtime.customInstaller regroupe le runtime minimal partagé pour une ou plusieurs applications.

 Le format 2 du rapport contient le contrat lu dans le lanceur natif : interface de démarrage, versions d'archive prises en charge, version de recherche du runtime et cible avec ou sans console. Les capacités ne sont pas déduites de la version du compilateur installé. Les anciens rapports sans ce contrat doivent être regeneres en reconstruisant l'application avec les lanceurs natifs actuels.


== Voir aussi

#nlink(<compiler:compiler.build.standaloneApplication>)[compiler.build.standaloneApplication];, #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions];, #nlink(<compiler:compiler_build_tutorial>)[compiler\_build\_tutorial];.

// Auteur: Allan CORNET
