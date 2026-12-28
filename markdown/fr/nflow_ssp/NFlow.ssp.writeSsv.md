# NFlow.ssp.writeSsv

Écrit des valeurs de paramètres dans un fichier de jeu de paramètres (.ssv).

## 📝 Syntaxe

- NFlow.ssp.writeSsv(ssvFile, pv)
- NFlow.ssp.writeSsv(ssvFile, pv, setName)

## 📥 Argument d'entrée

- ssvFile - vecteur de caractères : chemin du fichier <b>.ssv</b> à écrire.
- pv - structure scalaire : un champ par paramètre.
- setName - vecteur de caractères : nom du jeu de paramètres (par défaut : <b>'parameters'</b>).

## 📄 Description


<b>NFlow.ssp.writeSsv</b> écrit un fichier SSP 1.0 <b>ssv:ParameterSet</b> avec un paramètre par champ de <b>pv</b> : les valeurs <b>logical</b> deviennent Boolean, les valeurs entières Integer, les autres valeurs Real (écrites avec 15 chiffres significatifs). C'est l'inverse de <b>NFlow.ssp.readSsv</b>.

## 📚 Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

## 💡 Exemple

Écrire des valeurs de paramètres puis les relire

```matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
```


## 🔗 Voir aussi

[NFlow.ssp.readSsv](../nflow_ssp/NFlow.ssp.readSsv.md), [NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
