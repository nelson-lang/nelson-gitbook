# NFlow.ssp.readSsv

Lit les valeurs de paramètres d'un fichier de jeu de paramètres (.ssv).

## 📝 Syntaxe

- pv = NFlow.ssp.readSsv(ssvFile)

## 📥 Argument d'entrée

- ssvFile - vecteur de caractères ou chaîne scalaire : chemin d'un fichier de jeu de paramètres (<b>.ssv</b>, SSP 1.0 ou 2.0).

## 📤 Argument de sortie

- pv - structure avec un champ par paramètre.

## 📄 Description


<b>NFlow.ssp.readSsv</b> lit les paramètres d'un fichier <b>ssv:ParameterSet</b> : les valeurs numériques (Real, Float32, Float64, les types entiers) deviennent des double, les valeurs booléennes des logical, et les autres valeurs (String, Enumeration, Binary) sont gardées telles qu'écrites. Dans un nom de paramètre qui n'est pas un nom de champ valide, les autres caractères sont remplacés par <b>\_</b>. 

Un fichier qui n'est pas un jeu de paramètres est une erreur.

## 📚 Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

## 💡 Exemples

Écrire des valeurs de paramètres puis les relire

```matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
```
Lire le jeu de paramètres fourni avec les exemples

```matlab
values = NFlow.ssp.readSsv([modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssv'])
```


## 🔗 Voir aussi

[NFlow.ssp.writeSsv](../nflow_ssp/NFlow.ssp.writeSsv.md), [NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.info](../nflow_ssp/NFlow.ssp.info.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
