# BusAssignment


<p align="center">
<img src="BusAssignment.svg" width="72"/>
</p>
Remplace des membres choisis d un bus et laisse passer le reste inchangé.

## 📝 Syntaxe

- Type de bloc : BusAssignment

## 📥 Argument d'entrée

- ports d'entrée - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Remplace des membres choisis d un bus et laisse passer le reste inchangé. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>BusAssignment</code> | 
| Libellé | Bus Assignment | 

  

<b>Description</b> 

Remplace des membres choisis d'un bus et laisse passer le reste (Bus Assignment). Le port 0 est le bus de base ; son type fixe le type du bus de sortie ; les ports 1..N portent les signaux de remplacement, un par chemin dans <code>AssignedSignals</code>. La sortie est un bus du même type : une copie complète de la base ou la région empaquetée de chaque membre assigne est écrasée par l'entrée de remplacement correspondante. Le miroir de BusSelector ; toutes les voies de stockage (réel / imaginaire / int64) sont préservées. Simulation seule, comme les autres blocs de routage de bus. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=20 | 
| Port\_2 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=30 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>AssignedSignals</code> | [] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | BusAssignment | 
| Famille | Utilitaires | 
| Taille rendue | 90 x 60 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = copie du bus de base ; pour chaque chemin assigne k, écraser sa région empaquetée par l'entrée de remplacement k. 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/BusAssignment.cpp`


## 💡 Exemple

Un bus {pos=[1 2], count=7} ; assigner 'count' a 99 donne {pos=[1 2], count=99}.

```matlab
d.blocks={ struct('id','pos','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 2])), struct('id','cnt','type','Constant','inputs',0,'outputs',1,'params',struct('Value',7)), struct('id','nc','type','Constant','inputs',0,'outputs',1,'params',struct('Value',99)), struct('id','bc','type','BusCreator','inputs',2,'outputs',1,'params',struct('MemberNames',{{'pos','count'}})), struct('id','ba','type','BusAssignment','inputs',2,'outputs',1,'params',struct('AssignedSignals',{{'count'}})), struct('id','sel','type','BusSelector','inputs',1,'outputs',1,'params',struct('SelectedSignals',{{'count'}})), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','pos','to','bc','fromIndex',0,'toIndex',0), struct('from','cnt','to','bc','fromIndex',0,'toIndex',1), struct('from','bc','to','ba','fromIndex',0,'toIndex',0), struct('from','nc','to','ba','fromIndex',0,'toIndex',1), struct('from','ba','to','sel','fromIndex',0,'toIndex',0), struct('from','sel','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.1; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BusCreator](../../nflow_blocks/utility/BusCreator.md), [BusSelector](../../nflow_blocks/utility/BusSelector.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
