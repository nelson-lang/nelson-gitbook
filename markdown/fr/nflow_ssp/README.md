# NFlow SSP


    
Le module NFlow SSP lit, valide et écrit les fichiers du standard **System Structure and Parameterization** (SSP), versions **1.0** et **2.0**, et les convertit depuis et vers des modèles NFlow.

    
Un fichier SSP décrit un système fait de composants (en général des FMU), de leurs connecteurs et des connexions entre eux, avec des valeurs de paramètres, des correspondances de paramètres, des dictionnaires de signaux, des unités et une expérience par défaut. Un paquet (**.ssp**) est une archive ZIP qui contient les descriptions (**.ssd**) et les modèles des composants.

    
| Domaine | Fonctions principales |
| --- | --- |
| Niveau standard : lecture, écriture, validation | **NFlow.ssp.read**, **NFlow.ssp.write**, **NFlow.ssp.validate** |
| Conversion en modèle NFlow | **NFlow.ssp.import** |
| Conversion depuis un modèle NFlow | **NFlow.ssp.export** |
| Résumé d'un paquet | **NFlow.ssp.info** |
| Composition de modèles NFlow | **NFlow.ssp.compose** |
| Fichiers de jeux de paramètres (.ssv) | **NFlow.ssp.readSsv**, **NFlow.ssp.writeSsv** |


    
**Versions.** Chaque fichier est lu et écrit dans sa propre version sans perte : annotations, métadonnées et extensions propriétaires sont conservées. Un contenu SSP 1.0 passe tel quel en SSP 2.0. Un contenu SSP 2.0 est écrit en SSP 1.0 lorsqu'il a un équivalent SSP 1.0 ; par défaut **NFlow.ssp.write** refuse un contenu que SSP 1.0 ne sait pas représenter, et son option **'Tolerant'** abandonne ce contenu en l'enregistrant dans le fichier pour qu'une écriture SSP 2.0 ultérieure le restaure.

    
Les schémas XML du standard sont fournis avec le module, sous **resources/schema**.

  

## Functions

- [NFlow.ssp.compose](NFlow.ssp.compose.md) - Compose des modèles NFlow en un paquet SSP.
- [NFlow.ssp.export](NFlow.ssp.export.md) - Exporte un modèle NFlow en paquet ou description SSP 1.0 ou 2.0.
- [NFlow.ssp.import](NFlow.ssp.import.md) - Importe un paquet ou une description SSP 1.0 ou 2.0 comme modèle NFlow.
- [NFlow.ssp.info](NFlow.ssp.info.md) - Résumé d'un paquet SSP ou d'une description de structure système.
- [NFlow.ssp.read](NFlow.ssp.read.md) - Lit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).
- [NFlow.ssp.readSsv](NFlow.ssp.readSsv.md) - Lit les valeurs de paramètres d'un fichier de jeu de paramètres (.ssv).
- [NFlow.ssp.validate](NFlow.ssp.validate.md) - Valide un fichier SSP selon les schémas SSP 1.0 ou 2.0 et les règles de structure.
- [NFlow.ssp.write](NFlow.ssp.write.md) - Écrit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).
- [NFlow.ssp.writeSsv](NFlow.ssp.writeSsv.md) - Écrit des valeurs de paramètres dans un fichier de jeu de paramètres (.ssv).

