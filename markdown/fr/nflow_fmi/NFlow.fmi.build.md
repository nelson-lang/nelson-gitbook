# NFlow.fmi.build

Compile les sources C d'une FMU pour cette plateforme.

## 📝 Syntaxe

- fmuPath = NFlow.fmi.build(fmuFile)
- fmuPath = NFlow.fmi.build(fmuFile, outFile)
- [fmuPath, built] = NFlow.fmi.build(..., 'OnlyIfMissing', tf)

## 📥 Argument d'entrée

- fmuFile - une chaîne scalaire ou un vecteur ligne de caractères : le chemin d'une archive <b>.fmu</b> (FMI 2.0 ou 3.0).
- outFile - une chaîne scalaire ou un vecteur ligne de caractères : la FMU à écrire. Sans lui, <b>fmuFile</b> est mise à jour sur place.
- 'OnlyIfMissing' - un logique : <b>true</b> laisse telle quelle une FMU qui contient déjà un binaire pour cette plateforme (elle est seulement copiée vers <b>outFile</b>). Par défaut : <b>false</b>.

## 📤 Argument de sortie

- fmuPath - un vecteur ligne de caractères : le chemin de la FMU écrite.
- built - un logique : <b>true</b> lorsque les sources ont été compilées.

## 📄 Description


<b>NFlow.fmi.build</b> compile les sources C livrées dans une FMU en une bibliothèque partagée pour la plateforme courante, et l'ajoute à l'archive sous <b>binaries/<plateforme>/<modelIdentifier></b>. Une FMU qui ne livre que ses sources peut alors être simulée par les blocs <b>fmu</b> et <b>fmuMe</b>, <b>NFlow.fmi.coSimulate</b> et <b>NFlow.fmi.modelExchange</b>. 

Les fichiers sources, définitions du préprocesseur et répertoires d'inclusion sont lus dans <b>sources/buildDescription.xml</b> pour FMI 3.0, et dans les <b>SourceFiles</b> des interfaces Co-Simulation et Model Exchange de la description de modèle pour FMI 2.0. Les en-têtes FMI utilisés pour la compilation sont fournis avec Nelson. 

Le dossier de plateforme suit le standard FMI : un tuple de plateforme comme <b>x86\_64-windows</b>, <b>x86\_64-linux</b> ou <b>aarch64-windows</b> pour FMI 3.0, et <b>win64</b>, <b>linux64</b> ou <b>darwin64</b> pour FMI 2.0 sur les plateformes x86. 

Un compilateur C doit être configuré (<b>havecompiler</b>, <b>configuremsvc</b> ou <b>configuremingw</b>) ; CMake pilote la compilation. 

<b>NFlow.ssp.import</b> appelle <b>NFlow.fmi.build</b> avec <b>'OnlyIfMissing'</b> sur les modèles de composants d'un paquet SSP qui n'ont pas de binaire pour cette plateforme : la copie du paquet placée à côté du modèle est compilée, le paquet reste inchangé, et le rapport d'import contient une entrée <b>fmuBuilt</b>. 

Des erreurs sont levées lorsque la FMU est introuvable (<b>fmuNotFound</b>), ne déclare aucun fichier source (<b>noSources</b>), lorsqu'aucun compilateur n'est configuré (<b>noCompiler</b>) ou lorsque la compilation échoue (<b>buildFailed</b>).

## 💡 Exemples

Une FMU qui contient déjà un binaire pour cette plateforme est conservée telle quelle.

```matlab
fmu = [modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'];
[p, built] = NFlow.fmi.build(fmu, [tempdir(), '/Dahlquist_copy.fmu'], 'OnlyIfMissing', true)
```
Compiler une FMU qui ne livre que ses sources (nécessite un compilateur C).

```matlab
tree = [tempname(), '_dahlquist'];
unzip([modulepath('nflow_fmi', 'root'), '/examples/Dahlquist.fmu'], tree);
rmdir([tree, '/binaries'], 's');
src = [tempdir(), '/DahlquistSources.fmu'];
zip(src, {[tree, '/modelDescription.xml'], [tree, '/sources']}, [tree, '/']);
p = NFlow.fmi.build(src);
r = NFlow.fmi.coSimulate(p, 1, 0.1);
r.outputs(end)
```


## 🔗 Voir aussi

[NFlow.fmi.info](../nflow_fmi/NFlow.fmi.info.md), [NFlow.fmi.coSimulate](../nflow_fmi/NFlow.fmi.coSimulate.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.1.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
