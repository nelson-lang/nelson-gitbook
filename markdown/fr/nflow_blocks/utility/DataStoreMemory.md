# DataStoreMemory


<p align="center">
<img src="DataStoreMemory.svg" width="72"/>
</p>
Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale).

## 📝 Syntaxe

- Type de bloc : DataStoreMemory

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - Aucun port de sortie (ce bloc n en a aucun).

## 📄 Description


Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>DataStoreMemory</code> | 
| Libellé | Data Store Memory | 

  

<b>Description</b> 

Déclare une mémoire nommée (<code>DataStoreName</code>) avec une <code>InitialValue</code>, sans aucun fil. La mémoire est écrite par des blocs <code>DataStoreWrite</code> et lue par des blocs <code>DataStoreRead</code> qui référencent le même nom. 

Portée : une mémoire est visible dans le niveau (modèle ou sous-système) où elle est placée et dans tous les niveaux inférieurs. Un <code>DataStoreRead</code> ou un <code>DataStoreWrite</code> utilise la mémoire de ce nom la plus proche en remontant la hiérarchie : une mémoire déclarée dans un sous-système masque une mémoire du même nom déclarée au-dessus. Deux mémoires du même nom dans le même niveau sont une erreur (<code>dataStoreDuplicate</code>). 

<code>InitialValue</code> est un nombre ou un vecteur : son nombre d'éléments fixe la largeur de la mémoire et de chacune de ses lectures et écritures. Une valeur qui n'est ni un nombre ni une liste de nombres est une erreur. 

Toutes les écritures d'une mémoire s'exécutent avant toutes ses lectures dans le même pas : une lecture renvoie la valeur écrite dans ce pas. 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

Ce bloc n'a aucun port de sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>DataStoreName</code> | A | 
| <code>InitialValue</code> | 0 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DataStoreMemory | 
| Famille | Utilitaires | 
| Taille rendue | 70 x 60 | 
| Phases | INIT | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT : store[mémoire] = InitialValue (scalaire ou vecteur). Le bloc n'a pas de ports. 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. Chaque mémoire devient un champ d'état <code>ds_<nom></code> ; une mémoire déclarée dans un sous-système porte le chemin de son sous-système dans le nom du champ (par exemple <code>ds_M_sub</code>), et une mémoire vectorielle donne un champ par élément (<code>ds_V__e0</code>, <code>ds_V__e1</code>, ...). 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Exemple

Déclarer la mémoire 'M', y écrire une rampe et la relire dans le même pas.

```matlab
d.blocks={ struct('id','mem','type','DataStoreMemory','inputs',0,'outputs',0,'params',struct('DataStoreName','M','InitialValue',0)), struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','wr','type','DataStoreWrite','inputs',1,'outputs',0,'params',struct('DataStoreName','M')), struct('id','rd','type','DataStoreRead','inputs',0,'outputs',1,'params',struct('DataStoreName','M')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','wr','fromIndex',0,'toIndex',0), struct('from','rd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DataStoreWrite](../../nflow_blocks/utility/DataStoreWrite.md), [DataStoreRead](../../nflow_blocks/utility/DataStoreRead.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | portée par niveau (mémoire la plus proche en remontant la hiérarchie), erreur de nom en double, mémoires vectorielles |

<!--
## 👤 Auteur

Allan CORNET
-->
