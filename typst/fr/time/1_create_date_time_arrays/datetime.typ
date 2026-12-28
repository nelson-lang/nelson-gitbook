#import "../nelson_help.typ": *

= datetime <time:1_create_date_time_arrays.datetime>

Crée des tableaux datetime depuis des composants calendaires, du texte ou des représentations numériques.

== Syntaxe

- #raw("t = datetime()");
- #raw("t = datetime(y, m, d)");
- #raw("t = datetime(y, m, d, h, mi, s)");
- #raw("t = datetime(text, 'InputFormat', fmt)");
- #raw("t = datetime(x, 'ConvertFrom', kind)");

== Argument d'entrée

/ inputs: Année, mois, jour, composants horaires optionnels, texte, valeurs numériques et options nom-valeur comme Format, TimeZone, InputFormat, PivotYear, ConvertFrom, Epoch et TicksPerSecond.

== Argument de sortie

/ output: Un tableau datetime contenant les dates série, le format d affichage et la métadonnée de fuseau horaire.

== Description

Crée des tableaux datetime depuis des composants calendaires, du texte ou des représentations numériques.

 Utilisez datetime pour construire les valeurs temporelles manipulées par les autres fonctions du module. Les matrices numériques a trois ou six colonnes sont interprétées comme vecteurs date; les composants scalaires et tableaux sont étendus a une taille commune.

 #strong[string]; renvoie le texte formate de chaque élément et #strong[\<missing\>]; pour #strong[NaT]; ; l'affichage, #strong[char]; et #strong[cellstr]; conservent le texte NaT (#strong[cellstr(d, fmt)]; utilise le format #strong[fmt];). #strong[datetime(missing)];, et l'affectation de #strong[missing]; dans un tableau datetime, donnent #strong[NaT];.

 #strong[datetime.empty(m, n, ...)]; renvoie un tableau datetime vide ; agrandir un tableau par affectation remplit les nouveaux éléments avec #strong[NaT];. Une comparaison avec #strong[missing]; est fausse (#strong[\~\=]; est vraie), comme avec #strong[NaT];.

 #strong[TimeZone]; nomme un fuseau horaire (par exemple #strong['Europe\/Paris'];, #strong['UTC'];, un décalage fixe #strong['+05:30'];, un décalage duration, ou #strong['local']; pour le fuseau du système). Le modifier sur un datetime qui a un fuseau conserve les mêmes instants et déplace l'heure affichée ; sur un datetime sans fuseau il conserve l'heure affichée. Les entrées #strong[posixtime]; et #strong[juliandate]; sont des instants UTC. Des datetime de fuseaux différents se comparent, se soustraient et se concatenent par instant (dans le fuseau du premier opérande) ; un datetime avec fuseau ne se combine jamais avec un datetime sans fuseau. Une heure sautée par un changement d'heure est placée après le saut, une heure ambiguë est l'heure d'hiver, et les durées fixes comptent le temps écoule.

 Sans #strong[InputFormat];, la disposition du premier texte de date est détectée parmi 'yyyy-MM-dd HH:mm:ss.S', 'yyyy-MM-dd HH:mm:ss', 'yyyy-MM-dd HH:mm', 'yyyy-MM-dd hh:mm a', 'yyyy-MM-dd''T''HH:mm:ss', 'yyyy-MM-dd', 'dd-MMM-yyyy HH:mm:ss', 'dd-MMM-yyyy HH:mm', 'dd-MMM-yyyy', 'MM\/dd\/yyyy HH:mm:ss', 'MM\/dd\/yyyy', 'dd\/MM\/yyyy' (lorsque le jour dépasse 12) et 'MMM d, yyyy' (champs à un chiffre acceptés), puis utilisée pour tous les textes : un texte d'une autre disposition, ou dont le mois, le jour ou l'heure est invalide, donne #strong[NaT];. Un #strong[Format]; fourni est essayé en premier. Lorsque le premier texte de date n'a pas de disposition connue, une erreur est levée (le texte vide, #strong[NaT]; et les mots comme #strong[now]; ne sont pas des textes de date). Avec #strong[InputFormat];, les textes qui ne le suivent pas donnent #strong[NaT];, et une erreur n'est levée que si aucun ne le suit. Une disposition 'MM\/dd\/yyyy' devinée donne un avertissement (#strong[Nelson:datetime:AmbiguousDateString];) lorsqu'aucun jour ne dépasse 12, car 'dd\/MM\/yyyy' pourrait aussi convenir.

 Une année lue avec 'yyyy', 'uuuu' ou une disposition devinée est l'année telle qu'écrite ('24' est l'an 24). Avec 'y' ou 'yy', une année à deux chiffres tombe dans les 100 ans qui commencent à #strong[PivotYear]; (par défaut : l'année courante moins 50). Pour des champs numériques écrits sans séparateur (par exemple 'yyyyMMdd'), chaque champ sauf le premier prend toute sa largeur et le premier prend les chiffres restants ('240102' est le 2 janvier 2024), et les espaces de #strong[InputFormat]; correspondent à n'importe quels espaces du texte. Les champs de date absents du format viennent d'aujourd'hui (dans #strong[TimeZone];) au-dessus de son plus grand champ de date et valent 1 en dessous : 'HH:mm' donne aujourd'hui, 'dd' le mois courant, 'MM' le premier jour du mois ; les champs horaires absents valent 0.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
t = datetime(2024, 5, 17, 13, 14, 15)
[y, m, d] = ymd(t)
posixtime(datetime(1970, 1, 2))

``````


== Voir aussi

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:2_duration_calendar_duration.duration>)[duration];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
