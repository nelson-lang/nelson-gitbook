# NFlow.ssp.info

Résumé d'un paquet SSP ou d'une description de structure système.

## 📝 Syntaxe

- s = NFlow.ssp.info(sspFile)

## 📥 Argument d'entrée

- sspFile - vecteur de caractères ou chaîne scalaire : chemin d'un paquet SSP (<b>.ssp</b>) ou d'une description de structure système (<b>.ssd</b>).

## 📤 Argument de sortie

- s - structure : <b>name</b>, <b>components</b>, <b>connections</b>, <b>systemConnectors</b>, <b>version</b>, <b>variant</b>, <b>variants</b>, <b>valid</b>, <b>validation</b>, <b>exportableTo10</b>, <b>exportIssues</b> et <b>diagnostics</b> (voir la description).

## 📄 Description


<b>NFlow.ssp.info</b> lit le fichier avec <b>NFlow.ssp.read</b>, sans charger aucun modèle de composant, et le résume : 

| Champ | Contenu | 
| --- | --- | 
| **name** | nom de la structure système. | 
| **components** | tableau de structures {**name**, **source**, **type**, **implementation**, **parameterSources**, **inlineParameters**} : les composants du système racine et de ses systèmes imbriqués. **parameterSources** est la cellule des fichiers **.ssv** liés au composant ; **inlineParameters** contient les valeurs écrites dans la description (nombres en double, valeurs booléennes en logical, les autres valeurs telles qu'écrites). | 
| **connections** | tableau de structures {**startElement**, **startConnector**, **endElement**, **endConnector**} du système racine et de ses systèmes imbriqués ; un élément vide désigne un connecteur du système lui-même. | 
| **systemConnectors** | tableau de structures {**name**, **kind**} : connecteurs du système racine. | 
| **version**, **variant**, **variants** | version SSP de la description ('1.0' ou '2.0'), description lue et toutes les descriptions d'un paquet. | 
| **valid**, **validation** | résultat et rapport de **NFlow.ssp.validate**. | 
| **exportableTo10**, **exportIssues** | **true** lorsque le contenu peut être écrit en SSP 1.0 sans perte, sinon les raisons qui l'empêchent. | 
| **diagnostics** | diagnostics de **NFlow.ssp.read**. | 



## 📚 Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

## 💡 Exemple

Inspecter la composition de transmission régulée fournie

```matlab
f = [modulepath('nflow_fmi', 'root'), '/examples/ControlledDrivetrain.ssp'];
s = NFlow.ssp.info(f);
disp(s.name);
disp({s.components.name});
disp(numel(s.connections));
disp(s.valid);
```


## 🔗 Voir aussi

[NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
