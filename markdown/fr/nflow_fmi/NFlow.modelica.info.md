# NFlow.modelica.info

Indique l'OpenModelica utilisé par le pont Modelica de nflow.

## 📝 Syntaxe

- info = NFlow.modelica.info()

## 📤 Argument de sortie

- info - une structure scalaire décrivant l'installation d'OpenModelica, avec les champs listés ci-dessous.

## 📄 Description


<b>NFlow.modelica.info</b> indique le compilateur <b>OpenModelica</b> (<b>omc</b>) que le pont Modelica de nflow utilisera. Un bloc <b>modelica</b> compile un modèle Modelica en FMU avec OpenModelica puis le simule via le chemin FMI de nflow ; <b>NFlow.modelica.info</b> indique si cela est possible et quel OpenModelica est sélectionné. 

La structure <b>info</b> renvoyée a les champs suivants : 

| Champ | Classe | Détails | 
| --- | --- | --- | 
| available | logical | **true** lorsqu'un exécutable **omc** a été trouvé et s'exécute. | 
| capable | logical | **true** lorsqu'OpenModelica est non seulement présent mais capable d'exporter une FMU (le runtime d'export FMI est installé). Un modèle ne se simule que si **capable** vaut **true**. | 
| omc | char | le chemin résolu vers l'exécutable **omc**, ou une chaîne vide. | 
| home | char | le répertoire d'installation d'OpenModelica, ou une chaîne vide. | 
| version | char | la chaîne de version renvoyée par **omc**. | 
| reason | char | un état lisible ; en cas d'indisponibilité, il explique la cause et la solution. | 

 

La présence n'est pas la capacité : un exécutable <b>omc</b> peut s'exécuter tout en étant incapable de construire une FMU si son installation ne comporte pas le runtime d'export FMI. Concrètement, la détection vérifie la présence du répertoire <b>share/omc/runtime/c/fmi</b> sous le répertoire d'installation d'OpenModelica ; lorsqu'il est absent (installation incomplète, sans le runtime C / le support d'export FMI), <b>available</b> vaut <b>true</b> mais <b>capable</b> vaut <b>false</b>, et un bloc <b>modelica</b> bloque la simulation avec un message clair. Installez un OpenModelica complet, ou pointez nflow vers un tel OpenModelica avec <b>NFlow.modelica.configure</b>. 

L'emplacement d'OpenModelica est résolu dans l'ordre suivant : un chemin configuré avec <b>NFlow.modelica.configure</b>, la variable d'environnement <b>NELSON\_OPENMODELICA\_HOME</b> (spécifique à Nelson), la variable d'environnement <b>OPENMODELICAHOME</b>, les répertoires d'installation standard, puis <b>PATH</b>.

## 💡 Exemple

Vérifier qu'un modèle Modelica peut être simulé.

```matlab
info = NFlow.modelica.info();
if ~info.capable
  disp(info.reason);
end
```


## 🔗 Voir aussi

[NFlow.modelica.configure](../nflow_fmi/NFlow.modelica.configure.md), [NFlow.modelica.toFmu](../nflow_fmi/NFlow.modelica.toFmu.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
