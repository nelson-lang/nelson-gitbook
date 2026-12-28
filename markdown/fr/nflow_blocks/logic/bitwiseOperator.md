# BitwiseOperator


<p align="center">
<img src="BitwiseOperator.svg" width="72"/>
</p>
AND/OR/XOR/NAND/NOR/NOT bit-a-bit de l entrée avec un BitMask constant.

## 📝 Syntaxe

- Type de bloc : BitwiseOperator

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


AND/OR/XOR/NAND/NOR/NOT bit-a-bit de l entrée avec un BitMask constant. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>BitwiseOperator</code> | 
| Libellé | Bitwise Operator | 

  

<b>Description</b> 

Réinterprète l'entrée (entière) comme un entier non signe sur <code>NumBits</code> bits et applique l'<code>Operation</code> bit-a-bit choisie avec le <code>BitMask</code> constant. NOT ignore le masque. Le résultat est re-masque sur <code>NumBits</code> bits et renvoye en double. Élément par élément. 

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
| <code>Operation</code> | AND | 
| <code>BitMask</code> | 0 | 
| <code>NumBits</code> | 32 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | BitwiseOperator | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : x = (uint)round(u) & fullmask ; out = op(x, BitMask) & fullmask, avec fullmask = 2^NumBits - 1. 

<b>Équation ou règle</b> 
$$y = (u \star \text{BitMask}) \,\&\, (2^{\text{NumBits}}-1)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/BitwiseOperator.cpp`


## 💡 Exemple

ET de 12 (1100) avec le masque 10 (1010) sur 8 bits donne 8 (1000).

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',12)), struct('id','b','type','BitwiseOperator','inputs',1,'outputs',1,'params',struct('Operation','AND','BitMask',10,'NumBits',8)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','b','fromIndex',0,'toIndex',0), struct('from','b','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitSet](../../nflow_blocks/logic/BitSet.md), [BitClear](../../nflow_blocks/logic/BitClear.md), [ExtractBits](../../nflow_blocks/logic/ExtractBits.md), [ArithShift](../../nflow_blocks/logic/ArithShift.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
