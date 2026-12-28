# NFlow.validate

Vérifie un modèle par rapport au format nflow-3.

## 📝 Syntaxe

- NFlow.validate(model)
- tf = NFlow.validate(model)
- [tf, diagnostics] = NFlow.validate(model)

## 📥 Argument d'entrée

- model - un fichier .nflow, un système chargé (nom ou handle), ou une structure qui contient un document de modèle.

## 📤 Argument de sortie

- tf - vrai quand le modèle est un document nflow-3 valide.
- diagnostics - un tableau de structures aux champs <b>path</b> (un pointeur JSON vers la valeur fautive, '' pour le document entier) et <b>message</b>. Vide pour un modèle valide.

## 📄 Description


<b>NFlow.validate</b> vérifie un modèle en trois passes : 

- le JSON Schema du format, <b>resources/schema/nflow-3.schema.json</b> dans le module <b>nflow\_engine</b> : seulement des clés connues, leurs types, leurs valeurs permises ; 
- la structure de chaque niveau de diagramme, qu'un schéma ne sait pas exprimer : identifiants de blocs uniques dans leur niveau, fils qui nomment des blocs et des ports existants, étiquettes Goto utilisées une seule fois, blocs From d'un sous-système associés à un Goto ; 
- les paramètres de chaque bloc selon les genres que déclare sa bibliothèque (<b>paramSpecs</b> du manifeste <b>library.json</b>) : un paramètre de choix (<b>enum</b>) prend l'une des valeurs listées, un paramètre texte (<b>string</b>) est un texte, ou aussi un nombre quand le manifeste indique <b>allowNumber</b> (le nombre d'entrées de <b>Sum</b> et <b>Product</b>), une case à cocher (<b>boolean</b>) vaut true ou false, 1 ou 0, ou le texte 'on' ou 'off', un paramètre <b>expression</b> est un nombre, un tableau ou un texte d'expression. Seuls les paramètres déclarés des types de blocs connus sont vérifiés. 

Sans argument de sortie, les diagnostics sont affichés, un par ligne, sous la forme <b>chemin: message</b>. 

Le schéma lui-même ne vérifie que les paramètres <b>name</b>, <b>Commented</b>, <b>subsystem</b> et <b>Variants</b> ; les autres paramètres des blocs sont vérifiés par la troisième passe.

## 💡 Exemples

Vérifier un modèle d'exemple.

```matlab
NFlow.validate([modulepath('nflow_blocks'), '/examples/causal/PID_Demo.nflow'])
```
Diagnostics d'un document invalide.

```matlab
d = struct('format', 'nflow-3', 'runtime', '10', 'blocks', {{}}, 'connections', {{}});
[tf, diagnostics] = NFlow.validate(d)
diagnostics(1)
```


## 🔗 Voir aussi

[nflow_model_format](../nflow_engine/nflow_model_format.md), [NFlow.validateLibrary](../nflow_engine/NFlow.validateLibrary.md), [load_system](../nflow_engine/load_system.md), [sim](../nflow_engine/sim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
