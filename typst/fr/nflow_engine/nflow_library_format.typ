#import "nelson_help.typ": *

= nflow\_library\_format <nflow_engine:nflow_library_format>

Le format du manifeste de bibliothèque de blocs library.json, expliqué (référence du schéma JSON).

== Syntaxe

- #raw("Référence : la structure JSON d'un manifeste library.json.");

== Description

Une bibliothèque de blocs NFlow est un dossier qui contient un manifeste #strong[library.json];, encodé en UTF-8, et le plus souvent une bibliothèque native avec les traitements des blocs et un module de dessin #strong[blocks.js];. Le manifeste donne l'identité de la bibliothèque et une entrée par type de bloc : sa géométrie, ses ports, ses paramètres par défaut, le genre de chaque paramètre et la façon dont l'éditeur le dessine. #strong[ngen.blocklib]; et #strong[NFlow.fmi.toBlock]; l'écrivent ; les bibliothèques livrées avec NFlow sont dans le dossier #strong[libraries]; du module #strong[nflow\_blocks];.

 #strong[nflow-3, le format de Nelson 2.0.0.]; Un manifeste déclare #raw("\"format\": \"nflow-3\"");, et ce format est figé, comme le format des modèles. Un manifeste non conforme n'est pas chargé : #strong[NFlow.addlibrarypath]; et l'éditeur le signalent par l'avertissement #strong[Nelson:nflow\_engine:libraryIgnored];, qui nomme la bibliothèque, son manifeste et ses premiers problèmes, et #strong[NFlow.validateLibrary]; les liste tous.

 #strong[Les clés racine];

 

- #strong[id]; (requise) : l'identifiant de la bibliothèque, unique parmi les bibliothèques chargées. Le préfixe #raw("builtin."); est réservé aux bibliothèques livrées avec NFlow ; une bibliothèque externe qui porte un tel identifiant est ignorée.
- #strong[format]; (requise) : toujours #raw("\"nflow-3\"");.
- #strong[blocks]; (requise) : les types de blocs de la bibliothèque (voir plus bas).
- #strong[title]; : le nom affiché dans la palette (l'identifiant en son absence). #strong[version]; : la version de la bibliothèque, par exemple #raw("\"1.0.0\"");.
- #strong[comment];, #strong[license]; (un identifiant SPDX), #strong[author]; : des chaînes facultatives. #strong[metadata]; : un objet qui enregistre l'outil auteur (#raw("\"tool\"");, #raw("\"author\"");, #raw("\"created\"");) ; d'autres entrées sont permises.
- #strong[native]; : le nom de base de la bibliothèque native qui contient les traitements des blocs, à côté du manifeste ; l'extension de la plateforme est ajoutée en son absence. Sans elle, une bibliothèque native nommée #raw("blocks"); est recherchée.
- #strong[builtin]; : vrai pour les bibliothèques livrées avec NFlow. #strong[renderModule]; : #raw("false"); quand la bibliothèque n'a pas de #strong[blocks.js]; ; l'éditeur dessine alors les blocs d'après leur descripteur #strong[render];. La racine n'a pas d'autre clé.

 #strong[Un type de bloc];

 

- #strong[type]; (requise) : le type de bloc, unique dans la bibliothèque. C'est le #strong[type]; des blocs d'un modèle.
- #strong[label]; (requise) : le nom affiché dans la palette et sur un nouveau bloc. #strong[icon]; : le fichier d'icône de la palette, relatif au dossier de la bibliothèque. #strong[help]; : une description d'une ligne.
- #strong[phases]; : les phases de simulation du traitement du bloc, parmi #raw("\"INIT\"");, #raw("\"OUTPUT\"");, #raw("\"ALGEBRAIC\"");, #raw("\"AFTER_STEP\"");, #raw("\"UPDATE\"");, #raw("\"DERIVATIVE\"");, #raw("\"ZERO_CROSSING\""); et #raw("\"EVENT\"");.
- #strong[width];, #strong[height]; : la taille d'un nouveau bloc en pixels, supérieure à 0 (80 en leur absence).
- #strong[inputs];, #strong[outputs]; : les ports, dans l'ordre des ports. Chaque port est un objet avec, facultativement, #strong[x];, #strong[y]; (sa position sur le bloc), #strong[side]; (#raw("\"left\"");, #raw("\"right\"");, #raw("\"top\""); ou #raw("\"bottom\"");), #strong[name]; (unique parmi les ports de ce côté) et #strong[wireX];, #strong[wireY]; (le décalage de l'extrémité du fil).
- #strong[acausal];, #strong[domain];, #strong[physicalPins]; : un composant physique a #raw("\"acausal\": true");, son #strong[domain]; (#raw("\"electrical\"");, #raw("\"thermal\"");, #raw("\"translational\"");, #raw("\"rotational\""); ou #raw("\"planar\"");) et ses broches, chacune un objet avec un #strong[name]; (requis, unique dans le bloc, le nom qu'un modèle écrit #raw("\"blockId.pinName\""); dans ses #strong[physicalWires];) et, facultativement, son #strong[domain];, son #strong[side];, #strong[x]; et #strong[y];. Seul un bloc acausal a des broches, et un bloc acausal en a au moins une.
- #strong[defaultParams]; : les paramètres d'un nouveau bloc et leurs valeurs par défaut.
- #strong[paramSpecs]; : le genre de chaque paramètre déclaré (voir plus bas).
- #strong[render]; : la façon dont l'éditeur dessine le bloc quand la bibliothèque n'a pas de dessin pour lui (voir plus bas).
- #strong[fmiVersion];, #strong[parameters];, #strong[parameterDefaults]; : écrites par #strong[NFlow.fmi.toBlock]; pour un bloc qui exécute un FMU : la version FMI, les noms des paramètres du FMU et leurs valeurs initiales. Un type de bloc n'a pas d'autre clé.

 #strong[Genres de paramètres (paramSpecs)];

 #strong[paramSpecs]; associe à un nom de paramètre son genre, un objet distingué par #strong[kind];. #strong[NFlow.validate]; vérifie les paramètres des blocs d'un modèle par rapport à ces genres, et la valeur par défaut d'un paramètre dans #strong[defaultParams]; doit aussi être de son genre.

 

- #raw("{\"kind\": \"expression\"}"); : un nombre, un tableau ou un texte d'expression.
- #raw("{\"kind\": \"boolean\"}"); : une case à cocher : true ou false, 1 ou 0, ou le texte #raw("'on'"); ou #raw("'off'");.
- #raw("{\"kind\": \"string\"}"); : un texte ; avec #raw("\"allowNumber\": true");, un nombre est aussi accepté (le nombre d'entrées de #strong[Sum]; et #strong[Product];).
- #raw("{\"kind\": \"enum\", \"values\": [...]}"); : l'un des textes listés (au moins un) ; avec #raw("\"caseInsensitive\": true");, comparé sans tenir compte de la casse. #strong[Dessin (render)];

 #strong[render]; est un objet distingué par #strong[type];. Chaque forme accepte les couleurs #strong[backgroundColor];, #strong[borderColor]; et #strong[textColor];.

 

- #raw("\"image\""); : un fichier image, #strong[src]; (requis, relatif au dossier de la bibliothèque), avec #strong[svgMode]; (#raw("\"element\""); ou #raw("\"inline\"");), #strong[preserveAspectRatio];, #strong[bodyClass];, #strong[x];, #strong[y];, #strong[width];, #strong[height]; et #strong[defaultParams];.
- #raw("\"math\""); : une formule en notation TeX, #strong[formula];, avec #strong[textSize]; (un nombre de pixels ou une taille CSS), #strong[transferVariable]; (#raw("\"s\""); ou #raw("\"z\""); pour une fonction de transfert dessinée d'après ses num et den), #strong[bodyClass];, #strong[mathGroupClass];, #strong[useRectElement];, #strong[width];, #strong[height]; et #strong[defaultParams];.
- #raw("\"plot\""); : le contour d'un tracé, #strong[path]; (requis, des données de chemin SVG où #raw("{axisX}");, #raw("{axisY}");, #raw("{axisTop}"); et #raw("{axisRight}"); sont les bornes de la zone de tracé).
- #raw("\"toggle\""); : un interrupteur à deux positions, avec #strong[trackWidth];, #strong[trackHeight];, #strong[knobRadius];, #strong[bodyClass];, #strong[trackClass];, #strong[knobClass];, #strong[labelClass]; et #strong[defaultParams];.
- #raw("\"comment\""); : une annotation de texte du canevas, avec #strong[bodyClass];.
- #raw("\"label\""); : un texte, #strong[text]; (requis), dessiné sur le bloc. #strong[Schéma.]; Le format est défini par un JSON Schema, #strong[resources\/schema\/nflow-3.library.schema.json]; dans le module #strong[nflow\_engine];. #strong[NFlow.validateLibrary]; vérifie un manifeste par rapport à lui et aux règles ci-dessus qu'un schéma ne sait pas exprimer, et signale chaque problème avec un pointeur JSON.


== Exemples

Une bibliothèque avec un type de bloc : un gain avec un paramètre expression et un paramètre de choix, dessiné par une formule.

``````matlab
{
  "id": "user.demo",
  "title": "Demo",
  "version": "1.0.0",
  "format": "nflow-3",
  "native": "demo",
  "blocks": [
    {
      "type": "demoGain",
      "label": "Demo Gain",
      "phases": ["OUTPUT"],
      "width": 80,
      "height": 60,
      "inputs": [{ "x": 0, "y": 30, "side": "left" }],
      "outputs": [{ "x": 80, "y": 30, "side": "right" }],
      "defaultParams": { "Gain": 1, "Mode": "linear" },
      "paramSpecs": {
        "Gain": { "kind": "expression" },
        "Mode": { "kind": "enum", "values": ["linear", "square"] }
      },
      "render": { "type": "math", "formula": "K" }
    }
  ]
}
``````

Vérifier toutes les bibliothèques livrées avec NFlow.

``````matlab
root = [modulepath('nflow_blocks'), '/libraries'];
d = dir(root);
for k = 1:numel(d)
  if d(k).isdir && isfile([root, '/', d(k).name, '/library.json'])
    NFlow.validateLibrary([root, '/', d(k).name]);
  end
end
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.validateLibrary>)[NFlow.validateLibrary];, #nlink(<nflow_engine:NFlow.addlibrarypath>)[NFlow.addlibrarypath];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
