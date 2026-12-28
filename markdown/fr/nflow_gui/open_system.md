# open\_system

Ouvre l'éditeur nflow sur un modèle, un fichier modèle ou un fichier qu'un importeur convertit en modèle.

## 📝 Syntaxe

- open\_system(name)
- open\_system(handle)
- open\_system(file)

## 📥 Argument d'entrée

- name - un vecteur de caractères : le nom d'un modèle déjà chargé en mémoire.
- handle - un handle numérique vers un modèle créé par l'API programmatique.
- file - un vecteur de caractères : le chemin d'un fichier modèle <b>.nflow</b>, ou d'un fichier d'un autre format dont l'extension a un importeur enregistré (voir <b>NFlow.registerImporter</b>), par exemple une archive <b>.ssp</b> (System Structure and Parameterization) ou une description <b>.ssd</b>.

## 📄 Description


<b>open\_system</b> ouvre l'éditeur nflow sur un modèle. Un modèle déjà chargé en mémoire (par nom ou par handle) est capturé dans un fichier puis ouvert ; un fichier <b>.nflow</b> est ouvert directement. 

Un fichier d'une autre extension n'est pas un diagramme : l'importeur enregistré pour son extension avec <b>NFlow.registerImporter</b> le convertit en modèle <b>.nflow</b>, écrit dans un dossier de <b>tempdir()</b> qui porte le nom du fichier, et ce modèle est ouvert. Le module <b>nflow\_ssp</b> enregistre l'importeur des archives <b>.ssp</b> et des descriptions <b>.ssd</b> : il appelle <b>NFlow.ssp.import</b>, qui câble les composants par nom de connecteur dans un modèle exécutable. Une composition SSP peut ainsi être ouverte dans l'éditeur en une seule étape. 

L'éditeur travaille sur la capture avec laquelle il a été ouvert ; les modifications faites côté script pendant que la fenêtre est ouverte ne lui sont pas transmises en direct.

## 💡 Exemple

Ouvrir une composition SSP dans l'éditeur

```matlab
ssd = [modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssd'];
open_system(ssd);
```


## 🔗 Voir aussi

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md), [NFlow.ssp.info](../nflow_ssp/NFlow.ssp.info.md), [sim](../nflow_engine/sim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | open_system accepte une archive .ssp (importée puis ouverte) |
| 2.1.0   | open_system accepte aussi une description .ssd (SSP 1.0 ou 2.0) |
| 2.0.0   | les fichiers d'autres formats passent par le registre d'importeurs (NFlow.registerImporter) |

<!--
## 👤 Auteur

Allan CORNET
-->
