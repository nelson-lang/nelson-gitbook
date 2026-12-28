#import "nelson_help.typ": *

= nflow\_codegenerate <nflow_engine:nflow_codegenerate>

Génère du code C ou Rust autonome depuis un modèle nflow.

== Syntaxe

- #raw("nflow_codegenerate(model)");
- #raw("nflow_codegenerate(model, destination)");
- #raw("nflow_codegenerate(model, destination, includeMain)");
- #raw("nflow_codegenerate(model, destination, includeMain, lang)");
- #raw("r = nflow_codegenerate(model, destination, includeMain, lang, options)");

== Argument d'entrée

/ model: une chaîne : chemin du fichier .nflow.
/ destination: une chaîne : répertoire de destination (un sous-répertoire au nom du modèle est créé). Défaut : le répertoire du modèle.
/ includeMain: un logique : émet aussi un main exécutable (écriture CSV) et l'échafaudage de build (CMakeLists.txt pour C, Cargo.toml pour Rust). Défaut : true.
/ lang: une chaîne : 'C' (défaut) ou 'rust'.
/ options: une struct scalaire : champs 'build' (logique, compile le code génère via CMake \/ cargo), 'buildConfig' ('Release' par défaut), 'failOnWarning' (logique, transforme les warnings codegen en erreurs).

== Argument de sortie

/ r: une struct : 'dir' (répertoire génère) et 'warnings' (cell des warnings codegen, p. ex. une rétrogradation de solveur).

== Description

#strong[nflow\_codegenerate]; abaisse un diagramme nflow en #strong[C]; ou #strong[Rust]; autonome sans dépendance runtime : une struct #raw("ModelState");, #raw("nflow_init"); \/ #raw("nflow_step"); \/ #raw("nflow_terminate");, un champ #raw("ModelInput"); par label source externe et un champ #raw("ModelOutput"); par label sink externe (et par #raw("ToFile");).

 #strong[Solveurs.]; Pas fixe #raw("ode1"); (Euler avant par bloc) et #raw("ode4"); (un Runge–Kutta 4 global sur l'état continu empaqueté), plus l'adaptatif embarqué #raw("ode45"); (Dormand–Prince 5(4)). Sous #raw("ode4"); \/ #raw("ode45");, les surfaces de zéro-crossing (intégrateur borne, saturation, zone morte, switch, step) sont localisées par bissection exactement comme le simulateur. Les solveurs runtime-only (#raw("dae");, ...) sont rejetés. Quand un bloc ne peut pas rejoindre le schéma RK4, le modèle est rétrograde en Euler avec un warning #raw("solverDowngrade"); explicite ; #raw("ode1"); avertit que les croisements ne sont pas localisés.

 #strong[Couverture.]; Discret, math, logique, lookup (splines incluses), routage, abaissement bus et complexes, quantification des petits entiers\/booléens, voies entières 64 bits exactes, blocs discrets multi-cadence, îlots acausaux (linéaires, Newton embarque et mécanique plane sans joints), et sous-systèmes conditionnels (gates enable, trigger, reset, action). Les constructions non supportées sont rejetées avec un message type nommant le bloc fautif, jamais de code silencieusement faux.

 #strong[Paramètres.]; Les paramètres des blocs sont évalués comme dans la simulation : sur les variables du modèle, tableaux compris (#raw("\"N\"");, #raw("\"2*N\"");, #raw("\"N(2)\"");), et sur les paramètres de masque des sous-systèmes et des références de modèle englobants (avec leurs #raw("ParameterArguments");). Une valeur vectorielle ou matricielle atteint chaque élément généré. Un paramètre qui ne se résout pas arrête la génération avec un message nommant le bloc et le paramètre.

 #strong[Verification.]; Le code génère est validé localement par le harnais numérique (#raw("nflow_codegen_check_numeric");) : compiler, exécuter, et comparer les trajectoires échantillon par échantillon contre #raw("__nflow_simulate__");.


== Exemple

Générer du C, puis du Rust, depuis un fichier modèle.

``````matlab
% model = 'C:/models/lowpass.nflow';
% nflow_codegenerate(model, tempdir(), true, 'C');
% nflow_codegenerate(model, tempdir(), true, 'rust');
% r = nflow_codegenerate(model, tempdir(), true, 'C', struct('build', true));
``````


== Voir aussi

#nlink(<nflow_engine:sim>)[sim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
