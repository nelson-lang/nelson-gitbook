# nflow

Lance l'éditeur nflow, éventuellement sur un fichier modèle.

## 📝 Syntaxe

- nflow()
- nflow(file)
- h = nflow(file)

## 📥 Argument d'entrée

- file - un vecteur de caractères : le chemin d'un fichier modèle <b>.nflow</b> a ouvrir dans l'éditeur. Omis, l'éditeur s'ouvre sur un modèle vide.

## 📤 Argument de sortie

- h - un handle vers la fenêtre d'éditeur ouverte.

## 📄 Description


<b>nflow</b> ouvre l'éditeur nflow, un éditeur de diagrammes base navigateur pour construire et simuler des modèles. Appele sans argument, il s'ouvre sur un modèle vide ; appele avec un fichier <b>.nflow</b>, il ouvre ce modèle. 

<b>nflow</b> est le lanceur bas niveau. Pour ouvrir un modèle déjà chargé en mémoire (par nom ou par handle), ou une archive <b>.ssp</b>, utilisez <b>open\_system</b>, qui résout ces entrées puis ouvre l'éditeur. 

L'éditeur travaille sur le modèle avec lequel il a été ouvert ; les modifications faites cote script pendant que la fenêtre est ouverte ne lui sont pas transmises en direct. 

Pour ajuster une constante, un gain ou une annotation à son texte, faites un clic droit sur le bloc puis choisissez <b>Fit Block to Content</b>. Les connexions sont conservées et la modification peut être annulée ou rétablie. 

Les blocs et les types de données pris en charge dépendent de l'opération et de la cible de simulation ou de génération de code. Consultez l'aide de chaque bloc avant d'utiliser un modèle avec un autre outil.

## 💡 Exemple

Ouvrir un éditeur vide, puis un fichier modèle

```matlab
nflow();
model = [modulepath('nflow_blocks', 'root'), '/examples/acausal/Acausal_EMF_DC_Motor_Demo.nflow'];
nflow(model);
```


## 🔗 Voir aussi

[open_system](../nflow_gui/open_system.md), [new_system](../nflow_engine/new_system.md), [sim](../nflow_engine/sim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
