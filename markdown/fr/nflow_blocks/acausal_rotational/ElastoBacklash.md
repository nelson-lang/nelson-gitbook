# ElastoBacklash


<p align="center">
<img src="ElastoBacklash.svg" width="192"/>
</p>
Jeu rotatif : couple élastique avec une zone morte de jeu total b.

## 📝 Syntaxe

- Type de bloc : ElastoBacklash

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Rotation (acausal)). Jeu rotatif : couple élastique avec une zone morte de jeu total b. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Rotation (acausal) | 
| Type | <code>ElastoBacklash</code> | 
| Libellé | ElastoBacklash | 
| Solveur | Abaisse vers <code>mechanicalTranslationalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_rotational/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('ElastoBacklash', 'Rotational', 'rotational', 'mechanicalTranslationalIsland', ...
    'backlash', {{'a', 'a'}, {'b', 'b'}}, {{'c', 'c', 1, 'N.m/rad'}, {'b', 'play', 0, 'rad'}}, '', '', ...
    'Rotational backlash: elastic torque with a dead zone of total play b.');
```

</details>



## 🔗 Voir aussi

[EMF](../../nflow_blocks/acausal_rotational/EMF.md), [Inertia](../../nflow_blocks/acausal_rotational/Inertia.md), [RotSpring](../../nflow_blocks/acausal_rotational/RotSpring.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
