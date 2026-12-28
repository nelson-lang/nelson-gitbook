#import "nelson_help.typ": *

= nflow\_model\_format <nflow_engine:nflow_model_format>

Le format de fichier modèle .nflow, expliqué (référence du schéma JSON).

== Syntaxe

- #raw("Référence : la structure JSON d'un fichier modèle .nflow.");

== Description

Un modèle nflow est enregistré sous la forme d'un unique fichier texte #strong[JSON]; portant l'extension #strong[.nflow];, encodé en UTF-8. Le fichier est écrit par #strong[save\_system]; et relu par #strong[load\_system];. L'éditeur et l'API scriptée partagent la même structure sur disque.

 On modifie rarement ce fichier à la main, car on construit un modèle avec l'API scriptée (voir #strong[nflow\_build\_model];) ou l'éditeur. Le lire reste utile : il montre comment un diagramme est représenté, ce qui facilite l'inspection d'un modèle, la comparaison de deux versions dans un diff, ou la génération de modèles depuis votre propre code. Cette page décrit la structure partie par partie, puis liste chaque clé.

 #strong[nflow-3, le format de Nelson 2.0.0.]; Tout fichier modèle de cette version est écrit au format #raw("\"nflow-3\"");, et ce format est gelé : ses clés et leur sens ne changeront plus. Une version ultérieure qui apportera un nouveau format lira les fichiers nflow-3 et les convertira à leur ouverture. Un fichier dont le #strong[format]; n'est pas #raw("\"nflow-3\""); est refusé à la lecture (voir la clé #strong[format]; ci-dessous).

 #strong[La structure d'un fichier modèle];

 La racine est un objet JSON. Ses premières clés sont des champs d'identité : #strong[version]; et #strong[format]; donnent le schéma, #strong[metadata]; enregistre l'outil d'édition, et #strong[name]; est le nom du modèle. Viennent ensuite les deux tableaux principaux : #strong[blocks]; (les boîtes) et #strong[connections]; (les fils). Viennent enfin les réglages d'exécution, #strong[runtime]; et #strong[sampleTime];, qui donnent la durée et le pas de base. Tout fichier modèle a cette forme : quelques champs d'identité, une liste de blocs, une liste de fils, et les réglages d'exécution. Le premier exemple ci-dessous montre un modèle de signaux complet.

 #strong[Un bloc];

 Chaque entrée de #strong[blocks]; est une boîte sur le canevas :

 

- #strong[id]; : l'identifiant du bloc, unique dans son (sous-)système. C'est le nom que vous adressez dans #strong[add\_line]; et #strong[set\_param]; : #raw("\"id\": \"Gain\""); est le bloc que vous appelez #raw("'Gain'");.
- #strong[type]; : le type de bloc, déduit de son chemin de bibliothèque (par exemple #raw("\"Gain\"");, #raw("\"Resistor\"");).
- #strong[params]; : les paramètres du bloc. L'étiquette affichée y est enregistrée sous #raw("\"name\"");. Chaque paramètre documenté garde son propre nom, donc un gain de 2 s'écrit #raw("\"Gain\": 2");. Un paramètre numérique est un nombre, un tableau (un tableau interne par ligne pour une matrice : #raw("[[1, 2], [3, 4]]");) ou un texte d'expression évalué sur les variables du modèle, qui garde sa forme : #raw("\"[1 2 1]\""); est un vecteur, #raw("\"[1 2; 3 4]\""); une matrice 2 par 2, #raw("\"K\""); la variable tableau K. Dans un sous-système masqué, les paramètres du masque sont des variables du contenu du sous-système.
- #strong[x];, #strong[y]; : la position du bloc sur le canevas. #strong[rotation]; est son orientation en degrés.
- #strong[inputs];, #strong[outputs]; : le nombre de ports d'entrée et de sortie (entiers, 0 ou plus), pour les blocs dont le nombre de ports est explicite. Seuls #strong[id]; et #strong[type]; sont obligatoires, et un bloc n'a pas d'autre clé que les huit ci-dessus. Dans #strong[params];, tout paramètre de bloc est accepté ; le format lui-même définit ces entrées :

 

- #strong[name]; : l'étiquette affichée sur le canevas, une chaîne.
- #strong[Commented]; : #raw("\"off\""); (par défaut), #raw("\"on\""); (le bloc et les connexions qui le touchent sont écartés de la simulation) ou #raw("\"through\""); (le bloc est écarté et sa première entrée alimente ce que sa première sortie alimentait).
- #strong[subsystem]; : le diagramme interne d'un bloc sous-système, un objet avec ses propres tableaux #strong[blocks]; (obligatoire), #strong[connections]; et #strong[physicalWires];, sans autre clé. Le format s'imbrique.
- #strong[Variants]; : les choix d'un sous-système à variantes (voir ci-dessous).
- #strong[mask]; : le masque du bloc (voir ci-dessous). #strong[Sous-systèmes à variantes.]; Un bloc de type #strong[variantSubsystem]; liste ses choix dans #raw("params.Variants");, chacun un objet avec un #strong[name];, une #strong[condition]; et un #strong[subsystem]; (un diagramme interne, comme ci-dessus, avec les mêmes ports dans chaque choix). Avant la simulation, le choix actif remplace le bloc : le choix nommé par #raw("params.LabelModeActiveChoice"); s'il est renseigné (mode étiquette), sinon le premier dont la condition est vraie, sinon le choix dont la condition est #raw("(default)"); ; si aucun ne s'applique, la simulation s'arrête sur une erreur qui nomme le bloc. Une condition combine les variables du modèle, ses paramètres typés et les paramètres de masque des sous-systèmes englobants avec l'arithmétique, #raw("== ~= != < <= > >=");, #raw("&& || !"); et des parenthèses, par exemple #raw("MODE == 2 && GAIN > 0");.

 #strong[Références de modèle.]; Un bloc de type #strong[ModelReference]; exécute un autre fichier de modèle, nommé par #raw("params.ModelName"); (l'extension #raw(".nflow"); peut être omise ; un nom relatif part du dossier du modèle qui référence). Ses ports sont les ports externes du modèle référencé (Inports et Outports, dans l'ordre de leurs numéros). Les variables et paramètres typés du modèle référencé forment sa propre portée ; #raw("params.ParameterArguments"); (nom vers valeur) donne les valeurs de l'instance. Les références peuvent s'imbriquer ; un modèle qui se référence lui-même, directement ou non, est une erreur.

 #strong[Ports et étiquettes de signal.]; Les ports d'un niveau (le modèle, le contenu d'un sous-système) sont ses blocs #strong[Inport]; et #strong[Outport];, dans l'ordre de leur #raw("params.Port"); (1, 2, ...) ; leur #raw("params.name"); nomme le port. Aucune liste de ports n'est stockée. Un bloc #strong[Goto]; envoie un signal sous son #raw("params.GotoTag"); et les blocs #strong[From]; du même niveau portant ce tag le lisent ; un From sans son Goto est une erreur (#raw("unmatchedFromTag");).

 #strong[Masques.]; Un bloc est masqué lorsqu'il a #raw("params.mask");, un objet avec #raw("type");, #raw("description");, #raw("parameters");, #raw("initialization"); et #raw("display");. Chaque entrée de #raw("parameters"); a un #raw("name");, un #raw("prompt");, un #raw("type"); (#raw("\"edit\"");, #raw("\"checkbox\"");, #raw("\"popup\"");, ...), #raw("evaluate");, #raw("tunable");, une valeur #raw("value"); et, pour une liste, ses #raw("options"); ; chaque paramètre est une variable du contenu du bloc, qui masque la variable de même nom du parent. Cette version exécute les paramètres #raw("\"edit\""); évalués dont la valeur est un nombre (ou un texte qui est un nombre) ; les autres types de paramètre, un paramètre non évalué, le code d'initialisation et le dessin de l'icône gardent leur place dans le fichier mais arrêtent l'exécution avec #raw("maskFeatureUnsupported");. Dans un fichier de bloc (.nblock), le masque du bloc est la clé racine #raw("mask");. L'objet masque et ses paramètres n'ont pas d'autre clé que celles listées ici. #raw("params.masked"); et #raw("params.maskParameters"); ne sont pas des clés du format : #strong[NFlow.validate]; les signale et la simulation ne les lit pas.

 #strong[Pas d'échantillonnage des blocs.]; Le paramètre #raw("SampleTime"); d'un bloc vaut #raw("-1"); (hérité : le bloc tourne au pas de base), #raw("0"); (continu), #raw("inf"); (constant : le bloc est échantillonné au premier pas, puis garde sa valeur) ou une période positive, multiple entier du pas de base. Un texte est évalué sur les variables du modèle (et les paramètres de masque autour du bloc) : #raw("\"2*Ts\"");, #raw("\"inf\""); ; un texte qui ne se résout pas arrête l'exécution avec #raw("sampleTimeUnresolved");, jamais un retour muet au pas de base. Un décalage n'est pas pris en charge dans cette version : #raw("[Ts, offset]"); avec un décalage autre que 0 donne #raw("sampleTimeOffsetUnsupported");, une valeur négative autre que -1 donne #raw("invalidSampleTime");.

 #strong[Une connexion de signal, et l'indexation des ports];

 Chaque entrée de #strong[connections]; est un fil de signal entre deux blocs d'un même (sous-)système :

 

- #strong[from];, #strong[to]; : les identifiants des blocs source et cible.
- #strong[fromIndex];, #strong[toIndex]; : le port de sortie et le port d'entrée, sous forme d'index #strong[indexé à partir de 0];. Les index de ports diffèrent entre le fichier et l'API. Dans le #strong[fichier];, ils commencent à #strong[0]; ; dans l'#strong[API scriptée];, ils commencent à #strong[1];. Ainsi #raw("add_line(model, 'Src/1', 'K/1')"); (port 1 vers port 1) s'écrit dans le fichier #raw("\"fromIndex\": 0, \"toIndex\": 0");. L'index du fichier vaut le numéro de l'API moins un. Une connexion peut aussi porter un #strong[label]; facultatif (le nom du signal, #strong[nflow\_lineName];), son #strong[labelOffset]; (#raw("{\"x\": dx, \"y\": dy}");, où l'éditeur dessine l'étiquette) et des #strong[points]; (le tracé dessiné par l'éditeur : des paires #raw("[x, y]");, #raw("[x, y, 1]"); pour un point épinglé par l'utilisateur).

 #strong[Fils physiques dans les modèles acausaux];

 Un modèle causal s'écoule dans un sens, de la sortie vers l'entrée, si bien qu'un fil a un #strong[from]; et un #strong[to];. Un modèle physique (acausal) est différent : il joint les #strong[broches]; de vrais composants (les deux extrémités d'une résistance, le flasque d'une masse) en points partagés, sans direction. Le fichier l'enregistre dans un tableau de premier niveau distinct, #strong[physicalWires];, à côté de #strong[blocks]; et #strong[connections];.

 Chaque entrée de #strong[physicalWires]; est un #strong[nœud]; : un ensemble de broches partageant une même valeur (tension électrique, température ou position, avec la grandeur de flux correspondante équilibrée en ce point).

 

- #strong[pins]; : un tableau de chaînes, chacune écrite #raw("\"BlockId.pinName\""); (par exemple #raw("\"R1.p\"");, #raw("\"L1.n\"");, #raw("\"M1.flange\"");). Un nœud joint toujours #strong[deux broches ou plus];. Des appels successifs à #strong[add\_line]; qui partagent une broche fusionnent dans le même nœud, si bien qu'un tableau #strong[pins]; peut contenir trois entrées ou plus. Dans l'exemple acausal ci-dessous, #raw("[\"L1.n\", \"C1.p\", \"VS.p\"]"); est une telle jonction fusionnée. Deux autres signes marquent un modèle physique : le solveur est #raw("\"solver\": \"dae\"");, et un capteur apparaît dans les #strong[deux]; tableaux, car il a des broches physiques (dans #strong[physicalWires];) et une sortie de signal (dans #strong[connections];).

 #strong[Les clés racine au complet];

 

- #strong[version]; : une chaîne, la version d'édition (par exemple #raw("\"1.0.0\"");).
- #strong[format]; : l'identifiant du format, toujours #raw("\"nflow-3\""); ; #strong[save\_system]; et l'éditeur l'écrivent toujours. Un fichier sans #strong[format]; est lu comme nflow-3. Toute autre valeur est refusée à la lecture du fichier (#strong[load\_system];, #strong[open\_system];, #strong[sim];, l'éditeur) : les anciens formats de développement #raw("\"nflow-1\""); et #raw("\"nflow-2\""); avec l'erreur #strong[Nelson:nflow\_engine:unsupportedFormatVersion];, un fichier de bloc (#raw("\"nblock-2\"");) avec #strong[Nelson:nflow\_engine:unsupportedFormatVersion:reusableBlock];, et une valeur inconnue, comme le format d'une version plus récente, avec #strong[Nelson:nflow\_engine:unsupportedFormatVersion:newer];.
- #strong[metadata]; : un objet qui enregistre l'outil d'édition, #raw("\"tool\""); (#raw("\"Nelson nflow\"");), et des chaînes de provenance facultatives : #raw("\"author\"");, #raw("\"createdBy\"");, #raw("\"created\"");, #raw("\"lastSavedBy\""); et #raw("\"lastSavedAt\"");. D'autres entrées (celles d'un autre outil) sont permises et conservées.
- #strong[license];, #strong[comments]; : des chaînes facultatives conservées avec le modèle, le texte de sa licence et des commentaires libres. Elles ne changent pas la simulation.
- #strong[name]; : le nom du modèle. L'identité du modèle chargé appartient au document et reste stable au fil des modifications.
- #strong[blocks];, #strong[connections];, #strong[physicalWires]; : les tableaux décrits ci-dessus (le dernier présent uniquement dans les modèles physiques).
- #strong[parameters]; : un tableau facultatif de paramètres typés du modèle. Chacun est un objet avec #raw("\"name\""); et #raw("\"value\"");, et facultativement #raw("\"dataType\""); (#raw("\"double\"");, #raw("\"single\"");, #raw("\"int8\""); à #raw("\"uint64\"");, #raw("\"boolean\"");), #raw("\"unit\"");, #raw("\"min\"");, #raw("\"max\""); et #raw("\"description\"");. À la simulation, la valeur rejoint l'espace de travail du modèle comme une variable : elle est contrôlée par rapport à #strong[min]; et #strong[max]; et doit être représentable dans son type de données, sinon la simulation s'arrête (#strong[parameterOutOfRange];, #strong[parameterType];). Une affectation de même nom dans #strong[variables]; l'emporte. L'import et l'export SSP font correspondre les connecteurs de paramètres du système racine à ces paramètres.
- #strong[variables]; : une chaîne de définitions de l'espace de travail du modèle, vide par défaut : une ligne #raw("nom = expression"); par définition, évaluées dans l'ordre (une ligne voit les noms définis au-dessus, ainsi que #raw("pi"); et #raw("e");) ; une ligne qui commence par #raw("#"); est un commentaire, et une ligne qui ne donne pas un scalaire fini est ignorée.
- #strong[busTypes]; : un tableau facultatif des types de bus utilisés par les blocs de bus. Chacun est un objet avec un #raw("\"name\""); et ses #raw("\"members\"");, et facultativement #raw("\"nonvirtual\""); (un booléen) et #raw("\"description\"");. Chaque membre a un #raw("\"name\""); et facultativement un #raw("\"type\""); (son type de données, par exemple #raw("\"double\"");), un #raw("\"bus\""); (le nom d'un type de bus imbriqué), #raw("\"complex\"");, #raw("\"dims\"");, #raw("\"unit\""); et #raw("\"description\"");.
- #strong[enumTypes]; : un tableau facultatif de types énumérés, écrit par l'import SSP. Chacun est un objet avec un #raw("\"name\"");, ses #raw("\"literals\""); (des objets avec un #raw("\"name\""); et une valeur entière #raw("\"value\"");) et facultativement une #raw("\"description\"");.
- #strong[startTime]; : un nombre, le temps de début en secondes (#strong[set\_param(model, 'StartTime', ...)];), 0 s'il est absent. L'exécution couvre \[#strong[startTime];, #strong[runtime];\] et les blocs voient le temps absolu. La génération de code exige un temps de début nul.
- #strong[runtime]; : un nombre, le temps d'arrêt en secondes (#strong[set\_param(model, 'StopTime', ...)];). Il doit être supérieur à #strong[startTime];.
- #strong[sampleTime]; : un nombre, le pas d'échantillonnage de base en secondes (#strong[set\_param(model, 'SampleTime', ...)];).
- #strong[solver]; : une chaîne nommant la méthode d'intégration (#strong[set\_param(model, 'Solver', ...)];). Absente (ou #raw("\"discrete\"");), le moteur à pas fixe par défaut est conservé ; les modèles physiques utilisent #raw("\"dae\"");. Les noms NFlow sont #raw("\"auto\"");, #raw("\"discrete\"");, #raw("\"ode1\""); à #raw("\"ode5\""); (pas fixe), #raw("\"ode23\"");, #raw("\"ode45\"");, #raw("\"variableNonstiff\"");, #raw("\"variableStiff\"");, #raw("\"cvodesAdams\"");, #raw("\"cvodesBdf\"");, #raw("\"dae\""); et #raw("\"idas\""); (pas variable). Un nom du standard de fait est conservé tel qu'il est écrit : #raw("\"FixedStepDiscrete\""); est #raw("\"discrete\""); ; #raw("\"ode8\"");, #raw("\"ode1be\""); (pas fixe), #raw("\"ode23s\"");, #raw("\"ode23t\"");, #raw("\"ode23tb\""); et #raw("\"VariableStepDiscrete\""); (pas variable) s'exécutent tels quels ; #raw("\"ode113\""); est exécuté par #raw("\"cvodesAdams\"");, #raw("\"ode15s\""); par #raw("\"cvodesBdf\"");, #raw("\"daessc\""); par #raw("\"idas\""); et #raw("\"ode14x\""); par #raw("\"ode1be\"");, chacun avec un avertissement #strong[solverSubstituted];. Tout autre nom est une erreur.
- #strong[realTime]; : un booléen, indiquant si la simulation est cadencée sur l'horloge murale (#strong[EnablePacing];).
- #strong[stopFcn]; : une chaîne de commandes Nelson exécutées dans l'espace de travail de base à l'arrêt d'une simulation (#strong[StopFcn];).
- #strong[autoRoute];, #strong[locked]; : des booléens, indiquant si les fils sont routés automatiquement et si le diagramme est en lecture seule dans l'éditeur.
- #strong[canvasBackground]; : une chaîne, la couleur du canevas dans l'éditeur (#strong[ScreenColor];). Seules #strong[format];, #strong[blocks]; et #strong[connections]; sont obligatoires. La racine n'a pas d'autre clé que celles décrites sur cette page.

 Les réglages facultatifs du solveur sont enregistrés comme nombres lorsqu'ils sont présents : les tolérances #strong[relTol]; et #strong[absTol];, et les bornes de pas #strong[maxStep]; (0 \= aucune limite), #strong[minStep]; et #strong[initialStep]; (0 \= valeur par défaut du solveur) d'un solveur à pas variable, définis avec #strong[set\_param]; sous #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep]; et #strong[InitialStep];. La chaîne facultative #strong[zeroCrossControl]; (#strong[ZeroCrossControl];) vaut #raw("\"UseLocalSettings\""); (la valeur par défaut en son absence), #raw("\"EnableAll\""); ou #raw("\"DisableAll\""); : cette dernière détecte un passage par zéro au pas majeur suivant au lieu de le localiser entre deux pas. Les autres clés facultatives du solveur (voir #nlink(<nflow_engine:set_param>)[set\_param]; pour leur sens et leur valeur par défaut) sont les entiers #strong[maxOrder]; (1 à 5), #strong[maxConsecutiveZCs];, #strong[maxConsecutiveMinStep]; et #strong[refine];, le nombre #strong[consecutiveZCsStepRelTol]; (\> 0), les chaînes #strong[solverJacobianMethodControl]; (#raw("\"auto\"");, #raw("\"SparsePerturbation\"");, #raw("\"FullPerturbation\"");), #strong[maxConsecutiveZCsMsg]; (#raw("\"none\"");, #raw("\"warning\"");, #raw("\"error\"");), #strong[enableFixedStepZeroCrossing]; (#raw("\"on\"");, #raw("\"off\"");) et #strong[outputOption]; (#raw("\"RefineOutputTimes\"");, #raw("\"AdditionalOutputTimes\"");, #raw("\"SpecifiedOutputTimes\"");), et le tableau de nombres #strong[outputTimes];. Une valeur erronée de ces clés est une erreur qui nomme la clé. #strong[FixedStep]; et #strong[SolverType]; ne sont pas des clés du fichier : #strong[FixedStep]; est #strong[sampleTime]; et #strong[SolverType]; est déduit de #strong[solver]; (voir #nlink(<nflow_engine:set_param>)[set\_param];). Les champs de temps #strong[runtime]; et #strong[sampleTime]; sont enregistrés comme #strong[nombres]; JSON : une chaîne comme #raw("\"10\""); est une erreur qui nomme le champ.

 Les clés facultatives de couplage itératif résolvent, à chaque pas du moteur à pas fixe, les boucles algébriques formées par des blocs FMU co-simulés : #strong[iterativeCoupling]; (un booléen, #raw("false"); par défaut) l'active, #strong[couplingMethod]; choisit #raw("\"fixedPoint\""); (par défaut : substitutions successives) ou #raw("\"newton\""); (itérations de Newton sur les signaux de la boucle avec un jacobien par différences finies, qui revient aux substitutions lorsque le jacobien est singulier), #strong[couplingMaxIter]; est le nombre maximal d'itérations par pas (10 par défaut) et #strong[couplingTol]; la tolérance de convergence sur les signaux de la boucle (1e-6 par défaut). Un bloc dont le paramètre #strong[SampleTime]; dépasse #strong[sampleTime]; est mis à jour à ce rythme (blocs de premier niveau seulement).

 Les extraits ci-dessous sont annotés ; les commentaires sont illustratifs et ne font pas partie du JSON. Les deux derniers exemples produisent de vrais fichiers que vous pouvez ouvrir et lire.

 #strong[Schéma.]; Le format est défini par un JSON Schema, #strong[resources\/schema\/nflow-3.schema.json]; dans le module #strong[nflow\_engine];. #strong[NFlow.validate]; vérifie un fichier ou un modèle chargé par rapport à ce schéma et signale chaque problème avec un pointeur JSON.

 #strong[Enregistrement.]; #strong[save\_system]; et l'éditeur écrivent les clés d'un modèle chargé dans l'ordre du fichier ; une clé absente du fichier prend l'ordre du format (pour un bloc : #strong[id];, #strong[type];, #strong[x];, #strong[y];, #strong[rotation];, #strong[params];). L'éditeur garde les clés qu'il ne gère pas (une entrée #strong[metadata]; d'un autre outil, un paramètre de bloc qu'il ne connaît pas) et les réécrit sans les modifier.


== Exemples

Modèle causal (signal) : champs d'identité, blocs, connexions indexées à partir de 0, réglages d'exécution numériques.

``````matlab
{
  "version": "1.0.0",
  "format": "nflow-3",
  "metadata": { "tool": "Nelson nflow" },
  "name": "demo",
  "blocks": [
    { "id": "Sine",  "type": "Sin", "params": { "name": "Sine" },           "x": 60,  "y": 120, "rotation": 0 },
    { "id": "Gain",  "type": "Gain", "params": { "name": "Gain", "Gain": 2 }, "x": 220, "y": 120, "rotation": 0 },
    { "id": "Scope", "type": "Scope","params": { "name": "Scope" },          "x": 380, "y": 120, "rotation": 0 }
  ],
  "connections": [
    { "from": "Sine", "to": "Gain",  "fromIndex": 0, "toIndex": 0 },
    { "from": "Gain", "to": "Scope", "fromIndex": 0, "toIndex": 0 }
  ],
  "startTime": 0,
  "runtime": 10,
  "sampleTime": 0.01,
  "autoRoute": true,
  "locked": false
}
``````

RLC série acausal (physique) : physicalWires joint des broches nommées ; le nœud à 3 broches est une jonction fusionnée ; le solveur est "dae".

``````matlab
{
  "version": "1.0.0",
  "format": "nflow-3",
  "metadata": { "tool": "Nelson nflow" },
  "name": "rlc",
  "blocks": [
    { "id": "V1", "type": "ConstantVoltage", "params": { "name": "Vin", "V": 1 }, "x": 50,  "y": 280, "rotation": 90 },
    { "id": "R1", "type": "Resistor",        "params": { "name": "R1", "R": 1 },  "x": 200, "y": 210, "rotation": 0  },
    { "id": "L1", "type": "Inductor",        "params": { "name": "L1", "L": 1, "i0": 0 }, "x": 400, "y": 210, "rotation": 0 },
    { "id": "C1", "type": "Capacitor",       "params": { "name": "C1", "C": 1, "v0": 0 }, "x": 550, "y": 280, "rotation": 90 },
    { "id": "VS", "type": "VoltageSensor",   "params": { "name": "Vc" },          "x": 690, "y": 280, "rotation": 90 },
    { "id": "G",  "type": "Ground",          "params": {},                        "x": 50,  "y": 400, "rotation": 90 },
    { "id": "G2", "type": "Ground",          "params": {},                        "x": 550, "y": 400, "rotation": 90 },
    { "id": "sc", "type": "Scope",           "params": { "name": "Scope" },       "x": 850, "y": 300, "rotation": 0 }
  ],
  "connections": [
    { "from": "VS", "to": "sc", "fromIndex": 0, "toIndex": 0 }
  ],
  "solver": "dae",
  "runtime": 10,
  "sampleTime": 0.05,
  "physicalWires": [
    { "pins": ["V1.p", "R1.p"] },
    { "pins": ["R1.n", "L1.p"] },
    { "pins": ["L1.n", "C1.p", "VS.p"] },
    { "pins": ["G.p", "V1.n"] },
    { "pins": ["G2.p", "C1.n", "VS.n"] }
  ]
}
``````

Produire un fichier .nflow causal et le relire pour voir le format par vous-même.

``````matlab
new_system('fmt_demo');
add_block('nflow/source/Sin', 'fmt_demo/Sine');
add_block('nflow/math/Gain', 'fmt_demo/Gain', 'Gain', 2);
add_block('nflow/sink/Scope', 'fmt_demo/Scope');
add_line('fmt_demo', 'Sine/1', 'Gain/1');
add_line('fmt_demo', 'Gain/1', 'Scope/1');
set_param('fmt_demo', 'StopTime', 10, 'SampleTime', 0.01);
f = [tempdir(), 'fmt_demo.nflow'];
save_system('fmt_demo', f);
disp(fileread(f));
bdclose('fmt_demo');
``````

Produire un fichier .nflow RLC série acausal ; le bloc physicalWires montre le nœud fusionné L1.n-C1.p-VS.p.

``````matlab
new_system('rlc_fmt');
add_block('nflow/acausal_electrical/ConstantVoltage', 'rlc_fmt/V1', 'V', 1);
add_block('nflow/acausal_electrical/Resistor', 'rlc_fmt/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc_fmt/L1', 'L', 1, 'i0', 0);
add_block('nflow/acausal_electrical/Capacitor', 'rlc_fmt/C1', 'C', 1, 'v0', 0);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc_fmt/VS');
add_block('nflow/acausal_electrical/Ground', 'rlc_fmt/G1');
add_block('nflow/acausal_electrical/Ground', 'rlc_fmt/G2');
add_line('rlc_fmt', 'V1/p', 'R1/p');
add_line('rlc_fmt', 'R1/n', 'L1/p');
add_line('rlc_fmt', 'L1/n', 'C1/p');
add_line('rlc_fmt', 'C1/p', 'VS/p');
add_line('rlc_fmt', 'G1/p', 'V1/n');
add_line('rlc_fmt', 'C1/n', 'VS/n');
add_line('rlc_fmt', 'G2/p', 'C1/n');
set_param('rlc_fmt', 'StopTime', 10, 'SampleTime', 0.05, 'Solver', 'dae');
f = [tempdir(), 'rlc_fmt.nflow'];
save_system('rlc_fmt', f);
disp(fileread(f));
bdclose('rlc_fmt');
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.validate>)[NFlow.validate];, #nlink(<nflow_engine:nflow_library_format>)[nflow\_library\_format];, #nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:load_system>)[load\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [format nflow-3 : clé startTime.],
  [1.2.0], [nflow-3 : la Frequency du bloc sine est en rad\/s.],
  [2.0.0], [nflow-3 : les ports sont les blocs Inport \/ Outport (sans listes de ports), From \/ Goto relient les signaux par GotoTag ; le masque d'un bloc est params.mask. ; SampleTime : -1 hérité, 0 continu, inf constant, un texte évalué sur les variables du modèle (un texte non résolu est une erreur).],
  [2.1.0], [nflow-3 : noms de solveurs du standard de fait ; clés minStep, initialStep et zeroCrossControl ; nflow-3 est gelé : chaque clé racine et chaque clé de bloc est décrite, un fichier dans un autre format est refusé.],
  [2.2.0], [nflow-3 : clés maxOrder, solverJacobianMethodControl, maxConsecutiveZCs, consecutiveZCsStepRelTol, maxConsecutiveZCsMsg, maxConsecutiveMinStep, enableFixedStepZeroCrossing, outputOption, outputTimes et refine (facultatives) ; ode8, ode1be, ode23s, ode23t, ode23tb et VariableStepDiscrete s'exécutent tels quels.],
)

// Auteur: Allan CORNET
