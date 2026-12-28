# smartindent

Formatage et indentation d'un fichier Nelson

## 📝 Syntaxe

- smartindent(filename)
- smartindent(filename, indentsize)
- smartindent(filename, indentsize, dobackup)
- smartindent(filename, indentsize, dobackup, fullformat)

## 📥 Argument d'entrée

- filename - une chaîne : nom du fichier a formater.
- indentsize - un entier > 0. par défaut : 2
- dobackup - un booléen : false par défaut. Si true, crée un fichier .bak.
- fullformat - un booléen : true par défaut. Si false, seule l'indentation de début de ligne est modifiée.

## 📄 Description


<b>smartindent</b> valide, formate et indente le code Nelson sans l'exécuter. Par défaut, il normalise l'indentation, les espaces autour des opérateurs courants, les séparateurs et les blocs classdef. Mettre <b>fullformat</b> a false pour modifier uniquement l'indentation de début de ligne. 

Le formatage complet conserve les points accoles aux noms de packages, aux membres des objets et aux champs des structures, y compris les champs dynamiques comme <b>value.(name)</b>. Les opérateurs élément par élément conservent leur espacement d'opérateur. 

Les noms de blocs de classe comme <b>properties</b> et <b>methods</b> restent des identifiants ordinaires dans les instructions exécutables. Ils ouvrent des blocs d'indentation uniquement dans le corps de la classe. 

Les marqueurs de commentaire de bloc dans les tableaux de caractères, les chaînes et les commentaires de ligne restent du texte. Un vrai commentaire de bloc non termine est rejeté avant l'écriture du fichier. 

Un bloc ouvert et ferme sur la même ligne, comme <b>if ready, value = 1; end</b>, n'augmente pas l'indentation des lignes suivantes. Un <b>end</b> utilise dans une indexation ne ferme pas un bloc.


## 🔗 Voir aussi

[edit](../text_editor/edit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | paramètre fullformat ajouté |

<!--
## 👤 Auteur

Allan CORNET
-->
