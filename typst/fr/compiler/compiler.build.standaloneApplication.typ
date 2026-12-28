#import "nelson_help.typ": *

= compiler.build.standaloneApplication <compiler:compiler.build.standaloneApplication>

Construire une application autonome native.

== Syntaxe

- #raw("result = compiler.build.standaloneApplication(AppFile)");
- #raw("result = compiler.build.standaloneApplication(AppFile, Name, Value, ...)");
- #raw("result = compiler.build.standaloneApplication(options)");

== Description

Charger le module optionnel avec ncc('--help') ou addmodule(fullfile(nelsonroot(), 'modules', 'compiler'), 'compiler'). Cette fonction réutilise le packager applicatif existant, sans chaîne de compilation des sources.

 Fournir un point d'entrée .m existant et des paires nom-valeur, ou un objet scalaire compiler.build.StandaloneApplicationOptions. Les surchargés nom-valeur après un objet options sont refusées. La sortie est facultative.

 Le résultat est un objet compiler.build.Results. Files contient l'exécutable natif, l'archive .nca si EmbedArchive vaut false, et readme.txt. Windows utilise le sous-système Console ; les autres plateformes utilisent leur format natif. Il n'y a pas de compilation croisée.

 Sous macOS, le lanceur cible l'architecture de l'hôte. Une application graphique sélectionnée par ses dépendances utilise la boucle d'événements native et compiler.package.installer l'enveloppe dans un bundle .app ; une application console reste directement exécutable. compiler.build.standaloneWindowsApplication reste réserve à Windows.

 Cette fonction ne copie et n'embarque ni runtime ni installateur. Sur la machine destinataire, définir NELSONC\_RUNTIME\_ROOT vers un runtime installé compatible. Le mode ncc avec RuntimeMode\='bundled' reste disponible pour un runtime adjacent.

 Par défaut, l'exécutable embarque le code applicatif et les données sélectionnées. EmbedArchive\=false les place dans une archive .nca adjacente, a distribuer avec l'exécutable. AdditionalFiles accepte fichiers, dossiers et motifs, notamment les ressources .nh5 et .mat. AutoDetectDataFiles contrôle la détection automatique. Les services graphiques sont sélectionnés selon les dépendances, indépendamment de la console.

 Une construction précédente vérifiée du même ExecutableName et de la même architecture peut être reconstruite dans OutputDir. Le compilateur contrôle buildresult.json et chaque sortie enregistrée avant la construction, puis vérifie de nouveau leurs empreintes avant remplacement. Les sorties manquantes, modifiées ou sans rapport ne sont pas écrasées ; choisir alors un nouveau dossier. Les autres fichiers et dossiers sont conservés. Repasser EmbedArchive a true retire le fichier .nca précédent vérifie.

 Les nouvelles sorties et un journal d'intégrité sont prepares avant remplacement. La publication conserve les anciens fichiers et les restaure en cas d'erreur récupérable, notamment lorsqu'une sortie est verrouillée sous Windows. Un verrou du système refuse les publications simultanées et se libère à la fin du processus. Son fichier vide .nelsonc-publish.lock reste dans OutputDir et ne doit pas être supprimé pendant une construction.

 Après une interruption du processus, la construction suivante contrôle automatiquement .nelsonc-publish avant de lire l'ancien rapport. Elle restaure les anciennes sorties enregistrées ou termine le nettoyage si toutes les nouvelles sorties sont déjà vérifiées en place. Une première construction interrompue pendant la publication revient à un état sans sorties générées. Des fichiers modifiés ou inconnus, un journal invalide ou des sauvegardes manquantes arrêtent la récupération sans supprimer ces fichiers. Les anciens dossiers de publication sans journal nécessitent toujours une inspection. Seuls les fichiers du compilateur vérifiés par empreinte participent a la récupération ; les empreintes ne sont pas des signatures d'éditeur.

 Ne pas exécuter l'application ni modifier ses sorties pendant la publication. Ce mécanisme n'est ni un remplacement atomique de dossier ni une garantie contre les coupures de courant. Un arrêt pendant la préparation peut laisser un dossier privé .nelsonc-stage-\*, avant toute modification des anciennes sorties ; il ne bloque pas les constructions suivantes et n'est pas supprimé automatiquement. Le journal, le verrou et les fichiers de préparation sont propres a la construction, pas aux ressources applicatives ni aux dépendances du runtime.

 Seules les options listées dans StandaloneApplicationOptions sont opérationnelles. Les noms non pris en charge échouent explicitement ; le chiffrement, la conversion des arguments et les politiques de packages restent à implémenter.

 Le dossier de sortie contient aussi buildresult.json, un rapport de préparation de la distribution. Il ne fait pas partie de Results.Files et n'est pas nécessaire pour exécuter l'application. Une reconstruction vérifiée publie le nouveau rapport en dernier. Utiliser le nouvel objet Results après reconstruction ; les anciens résultats restent des instantanés des anciens fichiers. Voir compiler.build.Results pour le contenu et les limites du rapport.

 Les erreurs de chargement natif renvoient le code de sortie 2 avant le point d'entrée applicatif. Sous Windows, le diagnostic indique le chemin de la bibliothèque et le code système : 126 pour une bibliothèque ou dépendance absente, 193 pour un binaire invalide, et 127 lorsque l'export de démarrage manque. Ces messages vont vers la sortie d'erreur et, si configure, vers RuntimeLogFile.

 #strong[TreatInputsAsNumeric]; (false par défaut) active une conversion unique des arguments de fonction par la builtin str2double. Les formes de commande sont #strong[-n]; et #strong[--numeric-inputs];. Le texte invalide donne NaN, aucun argument n'est exécuté comme du code et argv('user') conserve le texte original. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour les valeurs prises en charge et le runtime requis.

 #strong[SupportPackages]; sélectionne la détection automatique, aucun paquet enregistre ou une liste de noms nmm autorisés. Voir #nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions]; pour la politique de dépendances et ses limites.


== Voir aussi

#nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions];, #nlink(<compiler:compiler.build.Results>)[compiler.build.Results];, #nlink(<compiler:compiler_build_tutorial>)[compiler\_build\_tutorial];.

// Auteur: Allan CORNET
