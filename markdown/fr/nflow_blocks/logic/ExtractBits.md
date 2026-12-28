# ExtractBits


<p align="center">
<img src="ExtractBits.svg" width="72"/>
</p>
Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite.

## 📝 Syntaxe

- Type de bloc : ExtractBits

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>ExtractBits</code> | 
| Libellé | Extract Bits | 

  

<b>Description</b> 

Extrait un champ contigu de <code>NumBitsToExtract</code> bits à partir du bit <code>StartBit</code> (base 0, LSB) de l'entrée entière et l'aligne à droite dans la sortie. Les valeurs sont réinterprétées comme entiers non signes sur <code>NumBits</code> bits. Élément par élément. 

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
| <code>StartBit</code> | 0 | 
| <code>NumBitsToExtract</code> | 8 | 
| <code>NumBits</code> | 32 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | ExtractBits | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = (x >> StartBit) & ((1 << NumBitsToExtract) - 1). 

<b>Équation ou règle</b> 
$$y = (u \gg \text{StartBit}) \,\&\, (2^{\text{NumBitsToExtract}}-1)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/ExtractBits.cpp`


## 💡 Exemple

Extraire le quartet haut de 180 (10110100) à partir du bit 4 : 1011 = 11.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',180)), struct('id','e','type','ExtractBits','inputs',1,'outputs',1,'params',struct('StartBit',4,'NumBitsToExtract',4,'NumBits',8)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','e','fromIndex',0,'toIndex',0), struct('from','e','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md), [ArithShift](../../nflow_blocks/logic/ArithShift.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
