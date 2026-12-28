# Assignment


<p align="center">
<img src="Assignment.svg" width="72"/>
</p>
Écrit des éléments dans un signal : out = base avec out[Indices] = valeurs.

## 📝 Syntaxe

- Type de bloc : Assignment

## 📥 Argument d'entrée

- ports d'entrée - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Écrit des éléments dans un signal : out = base avec out[Indices] = valeurs. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>Assignment</code> | 
| Libellé | Assignment | 

  

<b>Description</b> 

Écrit des éléments dans un signal (Assignment). Le port 0 est le signal de base ; sa largeur fixe la largeur de sortie ; le port 1 porte les valeurs de remplacement. <code>Indices</code> (base 1) choisit quels éléments de base sont écrasés par les valeurs successives : <code>out = base</code>, puis <code>out[Indices[k]] = values[k]</code>. Les éléments non listes passent inchangés. Simulation seule (routage a forme vectorielle, comme reshape / selector) : pas de chemin de génération de code scalaire. 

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
| <code>Indices</code> | [1] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Assignment | 
| Famille | Utilitaires | 
| Taille rendue | 90 x 60 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = base ; pour chaque k, out[Indices[k]-1] = values[k]. 

<b>Capacités étendues</b> 

Exécution native seulement (ce bloc n'est pas généré en code). 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/Assignment.cpp`


## 💡 Exemple

base [1 2 3 4], valeurs [90 70], Indices [2 4] -> [1 90 3 70].

```matlab
d.blocks={ struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 2 3 4])), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[90 70])), struct('id','a','type','Assignment','inputs',2,'outputs',1,'params',struct('Indices',[2 4])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','b','to','a','fromIndex',0,'toIndex',0), struct('from','v','to','a','fromIndex',0,'toIndex',1), struct('from','a','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.1; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Selector](../../nflow_blocks/utility/Selector.md), [Reshape](../../nflow_blocks/utility/Reshape.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
