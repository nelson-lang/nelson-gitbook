# Logic


<p align="center">
<img src="Logic.svg" width="72"/>
</p>
AND/OR/NAND/NOR/XOR/NXOR/NOT logique configurable des entrées.

## 📝 Syntaxe

- Type de bloc : Logic

## 📥 Argument d'entrée

- ports d'entrée - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


AND/OR/NAND/NOR/XOR/NXOR/NOT logique configurable des entrées. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>Logic</code> | 
| Libellé | Logical Operator | 

  

<b>Description</b> 

Un bloc logique unique et paramétrable : <code>Operator</code> choisit AND, OR, NAND, NOR, XOR, NXOR ou NOT. Il réduit les N entrées élément par élément (une entrée non nulle vaut vrai) : XOR est vrai quand un nombre impair d'entrées est vrai, NXOR quand un nombre pair d'entrées est vrai ; NOT prend une seule entrée et l'inverse. <code>Inputs</code> donne le nombre de ports d'entrée (NOT en a un). Une entrée NaN vaut faux. 

Toute autre valeur de <code>Operator</code> est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=26 | 
| Port\_2 | Signal numérique lu par le bloc. | gauche | x=0, y=54 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Operator</code> | AND | 
| <code>Inputs</code> | 2 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Logic | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : réduit les N entrées booléennes avec l'opérateur choisi ; sortie booléenne (0/1). 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/Logic.cpp`


## 💡 Exemple

NON-ET de deux constantes : NAND(1, 1) = 0.

```matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','g','type','Logic','inputs',2,'outputs',1,'params',struct('Operator','NAND')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','a','to','g','fromIndex',0,'toIndex',0), struct('from','b','to','g','fromIndex',0,'toIndex',1), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md), [CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace les anciens blocs logiques à opérateur unique (voir block_names) ; paramètre Inputs ; valeurs de paramètres du standard de fait (NXOR) |

<!--
## 👤 Auteur

Allan CORNET
-->
