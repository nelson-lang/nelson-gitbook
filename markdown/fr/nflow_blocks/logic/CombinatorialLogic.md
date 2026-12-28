# CombinatorialLogic


<p align="center">
<img src="CombinatorialLogic.svg" width="72"/>
</p>
Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées.

## 📝 Syntaxe

- Type de bloc : CombinatorialLogic

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>CombinatorialLogic</code> | 
| Libellé | Combinatorial Logic | 

  

<b>Description</b> 

L'unique entrée est un vecteur de N éléments booléens qui forme un index binaire (l'élément 0 est le bit de poids fort) ; la sortie est <code>TruthTable[index]</code>, ou <code>TruthTable</code> est une colonne de 2^N valeurs. Les entrées non nulles comptent pour 1. Le bloc est enregistré "vector-aware" (il accepte une entrée vectorielle et produit une sortie scalaire). 

Exécution native seulement : la lecture de ligne a entrée vectorielle n'est pas encore générée en code. Un index hors plage ou une table vide donne 0. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>TruthTable</code> | [0 1 1 0] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CombinatorialLogic | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : index = somme sur les bits (u[i] != 0) \* 2^(N-1-i) ; out = TruthTable[index]. 

<b>Équation ou règle</b> 
$$y = \text{TruthTable}\big[\textstyle\sum_i u_i\,2^{N-1-i}\big]$$
 

<b>Capacités étendues</b> 

Exécution native seulement (ce bloc n'est pas généré en code). 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/CombinatorialLogic.cpp`


## 💡 Exemple

Une table de vérité XOR a 2 entrées [0 1 1 0] appliquée au vecteur [1 0] donne 1.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 0])), struct('id','cl','type','CombinatorialLogic','inputs',1,'outputs',1,'params',struct('TruthTable',[0 1 1 0])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','cl','fromIndex',0,'toIndex',0), struct('from','cl','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
