# SubSystem


<p align="center">
<img src="SubSystem.svg" width="72"/>
</p>
Exécute un diagramme imbriqué comme un seul bloc.

## 📝 Syntaxe

- Block type: SubSystem

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Exécute un diagramme imbriqué comme un seul bloc. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>SubSystem</code> | 
| Libellé | Subsystem | 

  

<b>Description</b> 

Exécute un diagramme imbriqué comme un seul bloc. 

<b>For-each</b> 

Les ports du sous-système sont les blocs [Inport](../../nflow_blocks/source/Inport.md) et [Outport](../../nflow_blocks/sink/Outport.md) de son contenu : un Inport par entrée, un Outport par sortie. Leur paramètre <code>Port</code> (1, 2, ...) fixe l'ordre des ports, et leur paramètre <code>name</code> le nom de chaque port ; le contenu ne stocke aucune liste de ports. Un bloc de port sans <code>Port</code> vient après les blocs numérotés. Deux blocs de port d'un même côté ne peuvent pas partager un <code>Port</code>, qui est un entier à partir de 1 : la simulation s'arrête avec <code>duplicatePortNumber</code> ou <code>invalidPortNumber</code>. Ajouter un Inport ou un Outport lui donne le numéro suivant, en supprimer un renumérote les autres, et la création d'un sous-système dans l'éditeur numérote ses ports de haut en bas. Les blocs [From](../../nflow_blocks/source/From.md) et [Goto](../../nflow_blocks/sink/Goto.md) ne relient des signaux qu'à l'intérieur d'un niveau. 

<b>Masque.</b> Un sous-système qui a <code>params.mask</code> est masqué : ses paramètres de masque (<code>params.mask.parameters</code>, chacun avec un <code>name</code> et une <code>value</code>) sont des variables de son contenu, de sorte que deux instances du même sous-système s'exécutent avec leurs propres valeurs (un gain <code>K</code> à l'intérieur lit le <code>K</code> de son instance). Cette version exécute les paramètres <code>edit</code> évalués de valeur numérique ; les autres fonctions du masque arrêtent l'exécution avec <code>maskFeatureUnsupported</code>. Voir [nflow_model_format](../../nflow_engine/nflow_model_format.md). 

Avec un paramètre <code>forEach</code> <code>{"numIterations": N, "partition": [ports]}</code> le sous-système exécute son corps <code>N</code> fois par pas : une entrée partitionnée de largeur <code>N * w</code> fournit a l'itération <code>i</code> sa tranche de largeur <code>w</code> d'indice <code>i</code>, une entrée non partitionnée est diffusée à chaque itération, et chaque sortie interne de largeur <code>w_out</code> est concaténée en une sortie externe de largeur <code>N * w_out</code>. Cela applique un même sous-diagramme reutilisable élément par élément sur un vecteur ou un banc de canaux. Le corps peut porter un état par itération, discret (un retard unitaire ou un filtre discret) ou continu (un intégrateur ou une fonction de transfert intégré par le solveur) : chaque itération garde un historique independant / intègre son propre canal. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=120, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>name</code> | Subsystem | 
| <code>subsystem</code> |  | 
| <code>forEach</code> | [] (pas d itération) | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>name</code> 
- <code>subsystem</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | SubSystem | 
| Famille | Blocs utilitaires | 
| Taille graphique | 120 x 80 | 
| Phases | INIT, OUTPUT, ALGEBRAIC, UPDATE | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT construit l état interne depuis la spécification subsystem et ordonnance les blocs internes par phase. 
- OUTPUT route les entrées externes, exécute les sorties internes et recopie les sorties externes. 
- ALGEBRAIC évalue les blocs algébriques internes; UPDATE avance les blocs internes de mise à jour. 

<b>Équation ou règle</b> 

nested model exécution 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


## 🔗 Voir aussi

[Mux](../../nflow_blocks/utility/Mux.md), [Demux](../../nflow_blocks/utility/Demux.md), [comment](../../nflow_blocks/utility/comment.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
