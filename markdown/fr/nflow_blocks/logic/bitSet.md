# BitSet


<p align="center">
<img src="BitSet.svg" width="72"/>
</p>
Met à 1 le bit a la position BitIndex de l entrée entière.

## 📝 Syntaxe

- Type de bloc : BitSet

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Met à 1 le bit a la position BitIndex de l entrée entière. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>BitSet</code> | 
| Libellé | Bit Set | 

  

<b>Description</b> 

Met à 1 un bit unique (index <code>BitIndex</code>, base 0) de l'entrée entière via un OU avec un masque a un bit. Les valeurs sont réinterprétées comme entiers non signes sur <code>NumBits</code> bits. Élément par élément. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>BitIndex</code> | 0 | 
| <code>NumBits</code> | 32 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | BitSet | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = (x \| (1 << BitIndex)) & fullmask. 

<b>Équation ou règle</b> 
$$y = u \,|\, 2^{\text{BitIndex}}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/BitSet.cpp`


## 💡 Exemple

Mettre le bit 1 de 8 (1000) a 1 donne 10 (1010).

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',8)), struct('id','b','type','BitSet','inputs',1,'outputs',1,'params',struct('BitIndex',1,'NumBits',8)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','b','fromIndex',0,'toIndex',0), struct('from','b','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitClear](../../nflow_blocks/logic/BitClear.md), [BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
