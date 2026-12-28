# nflow\_library\_format

Le format du manifeste de bibliothèque de blocs library.json, expliqué (référence du schéma JSON).

## 📝 Syntaxe

- Référence : la structure JSON d'un manifeste library.json.

## 📄 Description


Une bibliothèque de blocs NFlow est un dossier qui contient un manifeste <b>library.json</b>, encodé en UTF-8, et le plus souvent une bibliothèque native avec les traitements des blocs et un module de dessin <b>blocks.js</b>. Le manifeste donne l'identité de la bibliothèque et une entrée par type de bloc : sa géométrie, ses ports, ses paramètres par défaut, le genre de chaque paramètre et la façon dont l'éditeur le dessine. <b>ngen.blocklib</b> et <b>NFlow.fmi.toBlock</b> l'écrivent ; les bibliothèques livrées avec NFlow sont dans le dossier <b>libraries</b> du module <b>nflow\_blocks</b>. 

<b>nflow-3, le format de Nelson 2.0.0.</b> Un manifeste déclare <code>"format": "nflow-3"</code>, et ce format est figé, comme le format des modèles. Un manifeste non conforme n'est pas chargé : <b>NFlow.addlibrarypath</b> et l'éditeur le signalent par l'avertissement <b>Nelson:nflow\_engine:libraryIgnored</b>, qui nomme la bibliothèque, son manifeste et ses premiers problèmes, et <b>NFlow.validateLibrary</b> les liste tous. 

<b>Les clés racine</b> 

- <b>id</b> (requise) : l'identifiant de la bibliothèque, unique parmi les bibliothèques chargées. Le préfixe <code>builtin.</code> est réservé aux bibliothèques livrées avec NFlow ; une bibliothèque externe qui porte un tel identifiant est ignorée. 
- <b>format</b> (requise) : toujours <code>"nflow-3"</code>. 
- <b>blocks</b> (requise) : les types de blocs de la bibliothèque (voir plus bas). 
- <b>title</b> : le nom affiché dans la palette (l'identifiant en son absence). <b>version</b> : la version de la bibliothèque, par exemple <code>"1.0.0"</code>. 
- <b>comment</b>, <b>license</b> (un identifiant SPDX), <b>author</b> : des chaînes facultatives. <b>metadata</b> : un objet qui enregistre l'outil auteur (<code>"tool"</code>, <code>"author"</code>, <code>"created"</code>) ; d'autres entrées sont permises. 
- <b>native</b> : le nom de base de la bibliothèque native qui contient les traitements des blocs, à côté du manifeste ; l'extension de la plateforme est ajoutée en son absence. Sans elle, une bibliothèque native nommée <code>blocks</code> est recherchée. 
- <b>builtin</b> : vrai pour les bibliothèques livrées avec NFlow. <b>renderModule</b> : <code>false</code> quand la bibliothèque n'a pas de <b>blocks.js</b> ; l'éditeur dessine alors les blocs d'après leur descripteur <b>render</b>. 

La racine n'a pas d'autre clé. 

<b>Un type de bloc</b> 

- <b>type</b> (requise) : le type de bloc, unique dans la bibliothèque. C'est le <b>type</b> des blocs d'un modèle. 
- <b>label</b> (requise) : le nom affiché dans la palette et sur un nouveau bloc. <b>icon</b> : le fichier d'icône de la palette, relatif au dossier de la bibliothèque. <b>help</b> : une description d'une ligne. 
- <b>phases</b> : les phases de simulation du traitement du bloc, parmi <code>"INIT"</code>, <code>"OUTPUT"</code>, <code>"ALGEBRAIC"</code>, <code>"AFTER_STEP"</code>, <code>"UPDATE"</code>, <code>"DERIVATIVE"</code>, <code>"ZERO_CROSSING"</code> et <code>"EVENT"</code>. 
- <b>width</b>, <b>height</b> : la taille d'un nouveau bloc en pixels, supérieure à 0 (80 en leur absence). 
- <b>inputs</b>, <b>outputs</b> : les ports, dans l'ordre des ports. Chaque port est un objet avec, facultativement, <b>x</b>, <b>y</b> (sa position sur le bloc), <b>side</b> (<code>"left"</code>, <code>"right"</code>, <code>"top"</code> ou <code>"bottom"</code>), <b>name</b> (unique parmi les ports de ce côté) et <b>wireX</b>, <b>wireY</b> (le décalage de l'extrémité du fil). 
- <b>acausal</b>, <b>domain</b>, <b>physicalPins</b> : un composant physique a <code>"acausal": true</code>, son <b>domain</b> (<code>"electrical"</code>, <code>"thermal"</code>, <code>"translational"</code>, <code>"rotational"</code> ou <code>"planar"</code>) et ses broches, chacune un objet avec un <b>name</b> (requis, unique dans le bloc, le nom qu'un modèle écrit <code>"blockId.pinName"</code> dans ses <b>physicalWires</b>) et, facultativement, son <b>domain</b>, son <b>side</b>, <b>x</b> et <b>y</b>. Seul un bloc acausal a des broches, et un bloc acausal en a au moins une. 
- <b>defaultParams</b> : les paramètres d'un nouveau bloc et leurs valeurs par défaut. 
- <b>paramSpecs</b> : le genre de chaque paramètre déclaré (voir plus bas). 
- <b>render</b> : la façon dont l'éditeur dessine le bloc quand la bibliothèque n'a pas de dessin pour lui (voir plus bas). 
- <b>fmiVersion</b>, <b>parameters</b>, <b>parameterDefaults</b> : écrites par <b>NFlow.fmi.toBlock</b> pour un bloc qui exécute un FMU : la version FMI, les noms des paramètres du FMU et leurs valeurs initiales. 

Un type de bloc n'a pas d'autre clé. 

<b>Genres de paramètres (paramSpecs)</b> 

<b>paramSpecs</b> associe à un nom de paramètre son genre, un objet distingué par <b>kind</b>. <b>NFlow.validate</b> vérifie les paramètres des blocs d'un modèle par rapport à ces genres, et la valeur par défaut d'un paramètre dans <b>defaultParams</b> doit aussi être de son genre. 

- <code>{"kind": "expression"}</code> : un nombre, un tableau ou un texte d'expression. 
- <code>{"kind": "boolean"}</code> : une case à cocher : true ou false, 1 ou 0, ou le texte <code>'on'</code> ou <code>'off'</code>. 
- <code>{"kind": "string"}</code> : un texte ; avec <code>"allowNumber": true</code>, un nombre est aussi accepté (le nombre d'entrées de <b>Sum</b> et <b>Product</b>). 
- <code>{"kind": "enum", "values": [...]}</code> : l'un des textes listés (au moins un) ; avec <code>"caseInsensitive": true</code>, comparé sans tenir compte de la casse. 

<b>Dessin (render)</b> 

<b>render</b> est un objet distingué par <b>type</b>. Chaque forme accepte les couleurs <b>backgroundColor</b>, <b>borderColor</b> et <b>textColor</b>. 

- <code>"image"</code> : un fichier image, <b>src</b> (requis, relatif au dossier de la bibliothèque), avec <b>svgMode</b> (<code>"element"</code> ou <code>"inline"</code>), <b>preserveAspectRatio</b>, <b>bodyClass</b>, <b>x</b>, <b>y</b>, <b>width</b>, <b>height</b> et <b>defaultParams</b>. 
- <code>"math"</code> : une formule en notation TeX, <b>formula</b>, avec <b>textSize</b> (un nombre de pixels ou une taille CSS), <b>transferVariable</b> (<code>"s"</code> ou <code>"z"</code> pour une fonction de transfert dessinée d'après ses num et den), <b>bodyClass</b>, <b>mathGroupClass</b>, <b>useRectElement</b>, <b>width</b>, <b>height</b> et <b>defaultParams</b>. 
- <code>"plot"</code> : le contour d'un tracé, <b>path</b> (requis, des données de chemin SVG où <code>{axisX}</code>, <code>{axisY}</code>, <code>{axisTop}</code> et <code>{axisRight}</code> sont les bornes de la zone de tracé). 
- <code>"toggle"</code> : un interrupteur à deux positions, avec <b>trackWidth</b>, <b>trackHeight</b>, <b>knobRadius</b>, <b>bodyClass</b>, <b>trackClass</b>, <b>knobClass</b>, <b>labelClass</b> et <b>defaultParams</b>. 
- <code>"comment"</code> : une annotation de texte du canevas, avec <b>bodyClass</b>. 
- <code>"label"</code> : un texte, <b>text</b> (requis), dessiné sur le bloc. 

<b>Schéma.</b> Le format est défini par un JSON Schema, <b>resources/schema/nflow-3.library.schema.json</b> dans le module <b>nflow\_engine</b>. <b>NFlow.validateLibrary</b> vérifie un manifeste par rapport à lui et aux règles ci-dessus qu'un schéma ne sait pas exprimer, et signale chaque problème avec un pointeur JSON.

## 💡 Exemples

Une bibliothèque avec un type de bloc : un gain avec un paramètre expression et un paramètre de choix, dessiné par une formule.

```matlab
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
```
Vérifier toutes les bibliothèques livrées avec NFlow.

```matlab
root = [modulepath('nflow_blocks'), '/libraries'];
d = dir(root);
for k = 1:numel(d)
  if d(k).isdir && isfile([root, '/', d(k).name, '/library.json'])
    NFlow.validateLibrary([root, '/', d(k).name]);
  end
end
```


## 🔗 Voir aussi

[NFlow.validateLibrary](../nflow_engine/NFlow.validateLibrary.md), [NFlow.addlibrarypath](../nflow_engine/NFlow.addlibrarypath.md), [nflow_model_format](../nflow_engine/nflow_model_format.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
