# datetime

Crée des tableaux datetime depuis des composants calendaires, du texte ou des représentations numériques.

## 📝 Syntaxe

- t = datetime()
- t = datetime(y, m, d)
- t = datetime(y, m, d, h, mi, s)
- t = datetime(text, 'InputFormat', fmt)
- t = datetime(x, 'ConvertFrom', kind)

## 📥 Argument d'entrée

- inputs - Année, mois, jour, composants horaires optionnels, texte, valeurs numériques et options nom-valeur comme Format, TimeZone, InputFormat, PivotYear, ConvertFrom, Epoch et TicksPerSecond.

## 📤 Argument de sortie

- output - Un tableau datetime contenant les dates série, le format d affichage et la métadonnée de fuseau horaire.

## 📄 Description


Crée des tableaux datetime depuis des composants calendaires, du texte ou des représentations numériques. 

Utilisez datetime pour construire les valeurs temporelles manipulées par les autres fonctions du module. Les matrices numériques a trois ou six colonnes sont interprétées comme vecteurs date; les composants scalaires et tableaux sont étendus a une taille commune. 

<b>string</b> renvoie le texte formate de chaque élément et <b><missing></b> pour <b>NaT</b> ; l'affichage, <b>char</b> et <b>cellstr</b> conservent le texte NaT (<b>cellstr(d, fmt)</b> utilise le format <b>fmt</b>). <b>datetime(missing)</b>, et l'affectation de <b>missing</b> dans un tableau datetime, donnent <b>NaT</b>. 

<b>datetime.empty(m, n, ...)</b> renvoie un tableau datetime vide ; agrandir un tableau par affectation remplit les nouveaux éléments avec <b>NaT</b>. Une comparaison avec <b>missing</b> est fausse (<b>~=</b> est vraie), comme avec <b>NaT</b>. 

<b>TimeZone</b> nomme un fuseau horaire (par exemple <b>'Europe/Paris'</b>, <b>'UTC'</b>, un décalage fixe <b>'+05:30'</b>, un décalage duration, ou <b>'local'</b> pour le fuseau du système). Le modifier sur un datetime qui a un fuseau conserve les mêmes instants et déplace l'heure affichée ; sur un datetime sans fuseau il conserve l'heure affichée. Les entrées <b>posixtime</b> et <b>juliandate</b> sont des instants UTC. Des datetime de fuseaux différents se comparent, se soustraient et se concatenent par instant (dans le fuseau du premier opérande) ; un datetime avec fuseau ne se combine jamais avec un datetime sans fuseau. Une heure sautée par un changement d'heure est placée après le saut, une heure ambiguë est l'heure d'hiver, et les durées fixes comptent le temps écoule. 

Sans <b>InputFormat</b>, la disposition du premier texte de date est détectée parmi 'yyyy-MM-dd HH:mm:ss.S', 'yyyy-MM-dd HH:mm:ss', 'yyyy-MM-dd HH:mm', 'yyyy-MM-dd hh:mm a', 'yyyy-MM-dd''T''HH:mm:ss', 'yyyy-MM-dd', 'dd-MMM-yyyy HH:mm:ss', 'dd-MMM-yyyy HH:mm', 'dd-MMM-yyyy', 'MM/dd/yyyy HH:mm:ss', 'MM/dd/yyyy', 'dd/MM/yyyy' (lorsque le jour dépasse 12) et 'MMM d, yyyy' (champs à un chiffre acceptés), puis utilisée pour tous les textes : un texte d'une autre disposition, ou dont le mois, le jour ou l'heure est invalide, donne <b>NaT</b>. Un <b>Format</b> fourni est essayé en premier. Lorsque le premier texte de date n'a pas de disposition connue, une erreur est levée (le texte vide, <b>NaT</b> et les mots comme <b>now</b> ne sont pas des textes de date). Avec <b>InputFormat</b>, les textes qui ne le suivent pas donnent <b>NaT</b>, et une erreur n'est levée que si aucun ne le suit. Une disposition 'MM/dd/yyyy' devinée donne un avertissement (<b>Nelson:datetime:AmbiguousDateString</b>) lorsqu'aucun jour ne dépasse 12, car 'dd/MM/yyyy' pourrait aussi convenir. 

Une année lue avec 'yyyy', 'uuuu' ou une disposition devinée est l'année telle qu'écrite ('24' est l'an 24). Avec 'y' ou 'yy', une année à deux chiffres tombe dans les 100 ans qui commencent à <b>PivotYear</b> (par défaut : l'année courante moins 50). Pour des champs numériques écrits sans séparateur (par exemple 'yyyyMMdd'), chaque champ sauf le premier prend toute sa largeur et le premier prend les chiffres restants ('240102' est le 2 janvier 2024), et les espaces de <b>InputFormat</b> correspondent à n'importe quels espaces du texte. Les champs de date absents du format viennent d'aujourd'hui (dans <b>TimeZone</b>) au-dessus de son plus grand champ de date et valent 1 en dessous : 'HH:mm' donne aujourd'hui, 'dd' le mois courant, 'MM' le premier jour du mois ; les champs horaires absents valent 0. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
t = datetime(2024, 5, 17, 13, 14, 15)
[y, m, d] = ymd(t)
posixtime(datetime(1970, 1, 2))

```


## 🔗 Voir aussi

[datetime](../../time/1_create_date_time_arrays/datetime.md), [duration](../../time/2_duration_calendar_duration/duration.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
