# nflow\_codegenerate

Génère du code C ou Rust autonome depuis un modèle nflow.

## 📝 Syntaxe

- nflow\_codegenerate(model)
- nflow\_codegenerate(model, destination)
- nflow\_codegenerate(model, destination, includeMain)
- nflow\_codegenerate(model, destination, includeMain, lang)
- r = nflow\_codegenerate(model, destination, includeMain, lang, options)

## 📥 Argument d'entrée

- model - une chaîne : chemin du fichier .nflow.
- destination - une chaîne : répertoire de destination (un sous-répertoire au nom du modèle est créé). Défaut : le répertoire du modèle.
- includeMain - un logique : émet aussi un main exécutable (écriture CSV) et l'échafaudage de build (CMakeLists.txt pour C, Cargo.toml pour Rust). Défaut : true.
- lang - une chaîne : 'C' (défaut) ou 'rust'.
- options - une struct scalaire : champs 'build' (logique, compile le code génère via CMake / cargo), 'buildConfig' ('Release' par défaut), 'failOnWarning' (logique, transforme les warnings codegen en erreurs).

## 📤 Argument de sortie

- r - une struct : 'dir' (répertoire génère) et 'warnings' (cell des warnings codegen, p. ex. une rétrogradation de solveur).

## 📄 Description


<b>nflow\_codegenerate</b> abaisse un diagramme nflow en <b>C</b> ou <b>Rust</b> autonome sans dépendance runtime : une struct <code>ModelState</code>, <code>nflow_init</code> / <code>nflow_step</code> / <code>nflow_terminate</code>, un champ <code>ModelInput</code> par label source externe et un champ <code>ModelOutput</code> par label sink externe (et par <code>ToFile</code>). 

<b>Solveurs.</b> Pas fixe <code>ode1</code> (Euler avant par bloc) et <code>ode4</code> (un Runge–Kutta 4 global sur l'état continu empaqueté), plus l'adaptatif embarqué <code>ode45</code> (Dormand–Prince 5(4)). Sous <code>ode4</code> / <code>ode45</code>, les surfaces de zéro-crossing (intégrateur borne, saturation, zone morte, switch, step) sont localisées par bissection exactement comme le simulateur. Les solveurs runtime-only (<code>dae</code>, ...) sont rejetés. Quand un bloc ne peut pas rejoindre le schéma RK4, le modèle est rétrograde en Euler avec un warning <code>solverDowngrade</code> explicite ; <code>ode1</code> avertit que les croisements ne sont pas localisés. 

<b>Couverture.</b> Discret, math, logique, lookup (splines incluses), routage, abaissement bus et complexes, quantification des petits entiers/booléens, voies entières 64 bits exactes, blocs discrets multi-cadence, îlots acausaux (linéaires, Newton embarque et mécanique plane sans joints), et sous-systèmes conditionnels (gates enable, trigger, reset, action). Les constructions non supportées sont rejetées avec un message type nommant le bloc fautif, jamais de code silencieusement faux. 

<b>Paramètres.</b> Les paramètres des blocs sont évalués comme dans la simulation : sur les variables du modèle, tableaux compris (<code>"N"</code>, <code>"2*N"</code>, <code>"N(2)"</code>), et sur les paramètres de masque des sous-systèmes et des références de modèle englobants (avec leurs <code>ParameterArguments</code>). Une valeur vectorielle ou matricielle atteint chaque élément généré. Un paramètre qui ne se résout pas arrête la génération avec un message nommant le bloc et le paramètre. 

<b>Verification.</b> Le code génère est validé localement par le harnais numérique (<code>nflow_codegen_check_numeric</code>) : compiler, exécuter, et comparer les trajectoires échantillon par échantillon contre <code>__nflow_simulate__</code>.

## 💡 Exemple

Générer du C, puis du Rust, depuis un fichier modèle.

```matlab
% model = 'C:/models/lowpass.nflow';
% nflow_codegenerate(model, tempdir(), true, 'C');
% nflow_codegenerate(model, tempdir(), true, 'rust');
% r = nflow_codegenerate(model, tempdir(), true, 'C', struct('build', true));
```


## 🔗 Voir aussi

[sim](../nflow_engine/sim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
