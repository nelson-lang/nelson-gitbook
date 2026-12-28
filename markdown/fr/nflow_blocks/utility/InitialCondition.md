# InitialCondition


<p align="center">
<img src="InitialCondition.svg" width="72"/>
</p>
Force la sortie a InitialValue au premier pas, puis transmet l entrée.

## 📝 Syntaxe

- Type de bloc : InitialCondition

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Force la sortie a InitialValue au premier pas, puis transmet l entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>InitialCondition</code> | 
| Libellé | IC | 

  

<b>Description</b> 

Émet le paramètre <code>InitialValue</code> au temps de simulation 0 puis transmet l'entrée inchangée à chaque pas suivant (t > 0). Utile pour amorcer une boucle algébrique ou définir la valeur d'un signal de retour avant que le premier échantillon réel soit disponible. Transparent pour t > 0. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=25 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=25 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>InitialValue</code> | 0 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | InitialCondition | 
| Famille | Utilitaires | 
| Taille rendue | 90 x 50 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = (t > 0) ? u : InitialValue. 

<b>Équation ou règle</b> 
$$y(t) = \begin{cases} \text{InitialValue} & t = 0 \\ u(t) & t > 0 \end{cases}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/InitialCondition.cpp`


## 💡 Exemple

Casser une boucle algébrique en amorcant le premier échantillon a 5.

```matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','ic','type','InitialCondition','inputs',1,'outputs',1,'params',struct('InitialValue',5)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','ic','fromIndex',0,'toIndex',0), struct('from','ic','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.5; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [DataStoreMemory](../../nflow_blocks/utility/DataStoreMemory.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
