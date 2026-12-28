# Date et Heure


    
Le module Time fournit des outils pour travailler avec les dates, les heures et les durées dans Nelson.

    
Il permet d'interroger l'heure courante, de mesurer le temps écoulé, d'effectuer des calculs sur les dates et heures, de convertir entre différentes représentations temporelles et de gérer des opérations liées au calendrier telles que les années bissextiles et la fin de mois.

    
Ce module permet une gestion précise du temps, la planification et la mesure de performance dans les scripts et applications.

  

## Création de tableaux de date et heure


    
Fonctions pour créer des valeurs date et heure et des représentations de date alternatives.

  

### Functions

- [NaT](1_create_date_time_arrays/NaT.md) - Crée des valeurs datetime not-a-time.
- [calendar](1_create_date_time_arrays/calendar.md) - Calendar.
- [clock](1_create_date_time_arrays/clock.md) - Renvoie la date et l'heure locales actuelles sous forme d'un vecteur date.
- [date](1_create_date_time_arrays/date.md) - Retourne la date courante sous forme de vecteur de caractères.
- [datenum](1_create_date_time_arrays/datenum.md) - d = datenum(...) Convertit différents formats de date en numéro de date série.
- [datetime](1_create_date_time_arrays/datetime.md) - Crée des tableaux datetime depuis des composants calendaires, du texte ou des représentations numériques.
- [datevec](1_create_date_time_arrays/datevec.md) - Convertit un numéro de date série en vecteur date.
- [eomdate](1_create_date_time_arrays/eomdate.md) - Renvoie le numéro de date série du dernier jour d un mois.
- [eomday](1_create_date_time_arrays/eomday.md) - Retourne le dernier jour du mois.
- [lweekdate](1_create_date_time_arrays/lweekdate.md) - Renvoie le dernier jour de semaine sélectionne dans un mois.
- [now](1_create_date_time_arrays/now.md) - Renvoie la date et l'heure courantes sous forme de numéro de date série.
- [nweekdate](1_create_date_time_arrays/nweekdate.md) - Renvoie le n-ieme jour de semaine sélectionne dans un mois.
- [today](1_create_date_time_arrays/today.md) - Renvoie le numéro de date série du jour courant.

## Durées et durées calendaires


    
Fonctions pour durées de longueur fixe et durées calendaires.

  

### Functions

- [caldays](2_duration_calendar_duration/caldays.md) - Crée des durées calendaires contenant des jours entiers.
- [calendarDuration](2_duration_calendar_duration/calendarDuration.md) - Crée des durées calendaires avec composants mois, jours et temps.
- [calmonths](2_duration_calendar_duration/calmonths.md) - Crée des durées calendaires contenant des mois calendaires.
- [calquarters](2_duration_calendar_duration/calquarters.md) - Crée des durées calendaires contenant des trimestres calendaires.
- [calweeks](2_duration_calendar_duration/calweeks.md) - Crée des durées calendaires contenant des semaines entières.
- [calyears](2_duration_calendar_duration/calyears.md) - Crée des durées calendaires contenant des années calendaires.
- [days](2_duration_calendar_duration/days.md) - Crée des durées depuis des jours ou convertit des durées en jours.
- [duration](2_duration_calendar_duration/duration.md) - Crée des durées de temps écoule.
- [hours](2_duration_calendar_duration/hours.md) - Crée des durées depuis des heures ou convertit des durées en heures.
- [milliseconds](2_duration_calendar_duration/milliseconds.md) - Crée des durées depuis des millisecondes ou convertit des durées en millisecondes.
- [minutes](2_duration_calendar_duration/minutes.md) - Crée des durées depuis des minutes ou convertit des durées en minutes.
- [seconds](2_duration_calendar_duration/seconds.md) - Crée des durées depuis des secondes ou extrait les secondes de durées.
- [years](2_duration_calendar_duration/years.md) - Crée des durées depuis des années ou convertit des durées en années.

## Composants de date et heure


    
Fonctions pour extraire et séparer les composants de date et heure.

  

### Functions

- [day](3_date_time_components/day.md) - Extrait les informations de jour de valeurs de date et heure.
- [hms](3_date_time_components/hms.md) - Sépare les valeurs datetime ou duration en heures, minutes et secondes.
- [hour](3_date_time_components/hour.md) - Composante heures de la date et de l'heure d'entrée.
- [minute](3_date_time_components/minute.md) - Composante minutes de la date et de l'heure d'entrée.
- [month](3_date_time_components/month.md) - Extrait les numéros ou noms de mois de valeurs de date et heure.
- [quarter](3_date_time_components/quarter.md) - Extrait les numéros de trimestre de valeurs de date et heure.
- [second](3_date_time_components/second.md) - Composante secondes de la date et de l'heure d'entrée.
- [timeofday](3_date_time_components/timeofday.md) - Renvoie le temps écoule depuis minuit pour des valeurs datetime.
- [week](3_date_time_components/week.md) - Calcule les numéros de semaine dans l année calendaire.
- [weekday](3_date_time_components/weekday.md) - Renvoie le jour de la semaine.
- [weeknum](3_date_time_components/weeknum.md) - Renvoie les numéros de semaine dans l année calendaire.
- [year](3_date_time_components/year.md) - Extrait les années de valeurs de date et heure.
- [ymd](3_date_time_components/ymd.md) - Sépare les valeurs datetime en composants année, mois et jour.

## Calculs et intervalles de dates


    
Fonctions pour décalages, différences, intervalles de dates et temps écoule.

  

### Functions

- [addtodate](4_date_arithmetic_ranges/addtodate.md) - Modifier un numéro de date par champ.
- [between](4_date_arithmetic_ranges/between.md) - Renvoie des durées calendaires entre deux valeurs datetime.
- [caldiff](4_date_arithmetic_ranges/caldiff.md) - Renvoie les différences calendaires entre valeurs datetime adjacentes.
- [dateshift](4_date_arithmetic_ranges/dateshift.md) - Décale des valeurs datetime vers des bornes calendaires ou jours de semaine choisis.
- [etime](4_date_arithmetic_ranges/etime.md) - Temps écoulé entre des vecteurs de date.
- [isbetween](4_date_arithmetic_ranges/isbetween.md) - Teste si des valeurs datetime appartiennent à un intervalle.
- [months](4_date_arithmetic_ranges/months.md) - Renvoie les mois calendaires entiers entre deux dates.

## Requêtes sur les tableaux de date et heure


    
Prédicats et fonctions de requête pour dates, heures, durées et fuseaux horaires.

  

### Functions

- [iscalendarduration](5_query_date_time_arrays/iscalendarduration.md) - Teste si une entrée est un tableau calendarDuration.
- [isdatetime](5_query_date_time_arrays/isdatetime.md) - Teste si une entrée est un tableau datetime.
- [isdst](5_query_date_time_arrays/isdst.md) - Teste si des valeurs datetime avec fuseau sont en heure d été.
- [isduration](5_query_date_time_arrays/isduration.md) - Teste si une entrée est un tableau duration.
- [isnat](5_query_date_time_arrays/isnat.md) - Teste les éléments datetime not-a-time.
- [isregular](5_query_date_time_arrays/isregular.md) - Teste si des valeurs datetime sont régulièrement espacées.
- [istimeseries](5_query_date_time_arrays/istimeseries.md) - Détermine si l entrée est un objet timeseries.
- [isweekend](5_query_date_time_arrays/isweekend.md) - Teste si des dates tombent un samedi ou un dimanche.
- [leapseconds](5_query_date_time_arrays/leapseconds.md) - Renvoie les données de secondes intercalaires disponibles pour le module time.
- [leapyear](5_query_date_time_arrays/leapyear.md) - Déterminer les années bissextiles.
- [timezonedst](5_query_date_time_arrays/timezonedst.md) - Indique si l'heure d'été est en vigueur dans un fuseau horaire à des dates numériques données.
- [timezonename](5_query_date_time_arrays/timezonename.md) - Forme canonique d'un nom de fuseau horaire.
- [timezoneoffset](5_query_date_time_arrays/timezoneoffset.md) - Décalage par rapport à UTC, en secondes, d'un fuseau horaire à des dates numériques données.
- [timezones](5_query_date_time_arrays/timezones.md) - Liste les noms de fuseaux horaires disponibles dans la base embarquée.
- [timezoneslist](5_query_date_time_arrays/timezoneslist.md) - Liste les noms de fuseaux horaires d'une base de fuseaux horaires.
- [tzoffset](5_query_date_time_arrays/tzoffset.md) - Renvoie les décalages UTC pour des valeurs datetime avec fuseau horaire.

## Texte et systèmes de temps externes


    
Conversions entre valeurs de date et heure, texte et systèmes numériques de temps externes.

  

### Functions

- [convertTo](6_text_and_external_time_systems/convertTo.md) - Convertit des valeurs datetime vers des représentations numériques choisies.
- [datestr](6_text_and_external_time_systems/datestr.md) - Convertit une date/heure en représentation textuelle.
- [exceltime](6_text_and_external_time_systems/exceltime.md) - Convertit des valeurs datetime en numéros de date série tableur.
- [juliandate](6_text_and_external_time_systems/juliandate.md) - Convertit des valeurs datetime en dates juliennes.
- [m2xdate](6_text_and_external_time_systems/m2xdate.md) - Convertit des dates série Nelson en numéros de date série tableur.
- [posixtime](6_text_and_external_time_systems/posixtime.md) - Convertit des valeurs datetime en secondes écoulées depuis l époque POSIX.
- [x2mdate](6_text_and_external_time_systems/x2mdate.md) - Convertit des numéros de date série tableur en dates série Nelson ou datetime.
- [yyyymmdd](6_text_and_external_time_systems/yyyymmdd.md) - Convertit des dates en nombres calendaires yyyymmdd.

## Timers et mesure du temps


    
Objets timer, planification, attentes et utilitaires de mesure du temps.

  

### Functions

- [cputime](7_timers/cputime.md) - Renvoie le temps CPU utilisé par votre session Nelson.
- [sleep](7_timers/sleep.md) - Met en pause l'exécution du code.
- [start](7_timers/start.md) - Démarrer un objet timer.
- [timer.start](7_timers/start.md) - Démarrer un objet timer.
- [startat](7_timers/startat.md) - Démarrer un timer a une date et une heure spécifiées.
- [timer.startat](7_timers/startat.md) - Démarrer un timer a une date et une heure spécifiées.
- [stop](7_timers/stop.md) - Arrêter un objet timer en cours d'exécution.
- [timer.stop](7_timers/stop.md) - Arrêter un objet timer en cours d'exécution.
- [tic](7_timers/tic.md) - Démarre un chronomètre.
- [time](7_timers/time.md) - Renvoie l'heure actuelle en secondes ou en nanosecondes depuis l'époque (epoch).
- [timeit](7_timers/timeit.md) - Mesure le temps nécessaire à l'exécution d'une fonction.
- [timer.delete](7_timers/timer.delete.md) - Arrêter et invalider des objets timer.
- [delete timer](7_timers/timer.delete.md) - Arrêter et invalider des objets timer.
- [timer.get](7_timers/timer.get.md) - Obtenir les valeurs des propriétés de timer.
- [get timer](7_timers/timer.get.md) - Obtenir les valeurs des propriétés de timer.
- [timer.isvalid](7_timers/timer.isvalid.md) - Déterminer quels handles de timer sont validés.
- [isvalid timer](7_timers/timer.isvalid.md) - Déterminer quels handles de timer sont validés.
- [timer.set](7_timers/timer.set.md) - Définir les valeurs des propriétés de timer.
- [set timer](7_timers/timer.set.md) - Définir les valeurs des propriétés de timer.
- [timer](7_timers/timer.md) - Créer un objet timer qui exécute des commandes après un délai ou a intervalles répétés.
- [objet timer](7_timers/timer.md) - Créer un objet timer qui exécute des commandes après un délai ou a intervalles répétés.
- [Fonctions de callback de timer](7_timers/timer_callback_functions.md) - Définir les commandes exécutées lors des événements de timer.
- [callbacks de timer](7_timers/timer_callback_functions.md) - Définir les commandes exécutées lors des événements de timer.
- [fonctions de rappel de timer](7_timers/timer_callback_functions.md) - Définir les commandes exécutées lors des événements de timer.
- [Conflits de file de timers](7_timers/timer_queuing_conflicts.md) - Contrôler le comportement lorsque des callbacks de timer sont encore en file quand un timer a cadence fixe se déclenche à nouveau.
- [gestion des conflits de file de timer](7_timers/timer_queuing_conflicts.md) - Contrôler le comportement lorsque des callbacks de timer sont encore en file quand un timer a cadence fixe se déclenche à nouveau.
- [busy mode timer](7_timers/timer_queuing_conflicts.md) - Contrôler le comportement lorsque des callbacks de timer sont encore en file quand un timer a cadence fixe se déclenche à nouveau.
- [timerfind](7_timers/timerfind.md) - Trouver les objets timer visibles qui correspondent à des critères de propriétés.
- [timerfindall](7_timers/timerfindall.md) - Trouver tous les objets timer qui correspondent à des critères de propriétés, y compris les timers caches.
- [toc](7_timers/toc.md) - Lire le chronomètre (stopwatch).
- [wait](7_timers/wait.md) - Attendre l'arrêt d'objets timer.
- [timer.wait](7_timers/wait.md) - Attendre l'arrêt d'objets timer.

## Séries temporelles


    
Séries temporelles, collections, événements, métadonnées et opérations associées.

  

### Functions

- [timeseries.addevent](8_timeseries/timeseries.addevent.md) - Ajoute un événement a un objet timeseries.
- [timeseries.addsample](8_timeseries/timeseries.addsample.md) - Ajoute un échantillon a un objet timeseries.
- [timeseries.append](8_timeseries/timeseries.append.md) - Ajoute des échantillons timeseries.
- [timeseries.delevent](8_timeseries/timeseries.delevent.md) - Supprime un événement d'un objet timeseries.
- [timeseries.delsample](8_timeseries/timeseries.delsample.md) - Supprime des échantillons d'un objet timeseries.
- [timeseries.detrend](8_timeseries/timeseries.detrend.md) - Supprime une tendance des données timeseries.
- [timeseries.display](8_timeseries/timeseries.display.md) - Affiche un objet timeseries.
- [timeseries.eq](8_timeseries/timeseries.eq.md) - Compare deux objets timeseries échantillon par échantillon.
- [timeseries.filter](8_timeseries/timeseries.filter.md) - Filtre les données timeseries.
- [timeseries.get](8_timeseries/timeseries.get.md) - Obtient la valeur d'une propriété d'un timeseries.
- [timeseries.getabstime](8_timeseries/timeseries.getabstime.md) - Renvoie les temps d'échantillon absolus.
- [timeseries.getdatasamples](8_timeseries/timeseries.getdatasamples.md) - Renvoie les échantillons de données par indice.
- [timeseries.getdatasamplesize](8_timeseries/timeseries.getdatasamplesize.md) - Renvoie la taille d'un échantillon de données.
- [timeseries.getinterpmethod](8_timeseries/timeseries.getinterpmethod.md) - Renvoie le nom de la méthode d'interpolation.
- [timeseries.getqualitydesc](8_timeseries/timeseries.getqualitydesc.md) - Renvoie les descriptions de qualité pour les codes de qualité.
- [timeseries.getsamples](8_timeseries/timeseries.getsamples.md) - Renvoie un sous-ensemble timeseries par indice.
- [timeseries.getsampleusingtime](8_timeseries/timeseries.getsampleusingtime.md) - Renvoie les échantillons sélectionnés par temps.
- [timeseries.gettsafteratevent](8_timeseries/timeseries.gettsafteratevent.md) - Renvoie les échantillons au temps d'un événement ou après.
- [timeseries.gettsafterevent](8_timeseries/timeseries.gettsafterevent.md) - Renvoie les échantillons après un événement.
- [timeseries.gettsatevent](8_timeseries/timeseries.gettsatevent.md) - Renvoie les échantillons au temps d'un événement.
- [timeseries.gettsbeforeatevent](8_timeseries/timeseries.gettsbeforeatevent.md) - Renvoie les échantillons au temps d'un événement ou avant.
- [timeseries.gettsbeforeevent](8_timeseries/timeseries.gettsbeforeevent.md) - Renvoie les échantillons avant un événement.
- [timeseries.gettsbetweenevents](8_timeseries/timeseries.gettsbetweenevents.md) - Renvoie les échantillons entre deux événements.
- [timeseries.idealfilter](8_timeseries/timeseries.idealfilter.md) - Applique un filtre idéal dans le domaine fréquentiel aux données timeseries.
- [timeseries.iqr](8_timeseries/timeseries.iqr.md) - Écart interquartile des données d'un timeseries.
- [timeseries.isequalwithequalnans](8_timeseries/timeseries.isequalwithequalnans.md) - Compare des objets timeseries en considérant comme égales les valeurs numériques manquantes.
- [timeseries.ldivide](8_timeseries/timeseries.ldivide.md) - Division gauche élément par élément des données timeseries.
- [timeseries.loadobj](8_timeseries/timeseries.loadobj.md) - Restaure un objet timeseries depuis des données sauvegardées.
- [timeseries.max](8_timeseries/timeseries.max.md) - Maximum des données d'un timeseries.
- [timeseries.mean](8_timeseries/timeseries.mean.md) - Moyenne des données d'un timeseries.
- [timeseries.median](8_timeseries/timeseries.median.md) - Médiane des données d'un timeseries.
- [timeseries.min](8_timeseries/timeseries.min.md) - Minimum des données d'un timeseries.
- [timeseries.minus](8_timeseries/timeseries.minus.md) - Soustrait des données timeseries.
- [timeseries.mldivide](8_timeseries/timeseries.mldivide.md) - Division matricielle gauche pour les données timeseries.
- [timeseries.mode](8_timeseries/timeseries.mode.md) - Mode des données d'un timeseries.
- [timeseries.mrdivide](8_timeseries/timeseries.mrdivide.md) - Division matricielle droite pour les données timeseries.
- [timeseries.mtimes](8_timeseries/timeseries.mtimes.md) - Multiplication matricielle pour les données timeseries.
- [timeseries.plot](8_timeseries/timeseries.plot.md) - Trace les données timeseries en fonction du temps.
- [timeseries.plus](8_timeseries/timeseries.plus.md) - Ajoute des données timeseries.
- [timeseries.rdivide](8_timeseries/timeseries.rdivide.md) - Division droite élément par élément des données timeseries.
- [timeseries.resample](8_timeseries/timeseries.resample.md) - Rééchantillonne un objet timeseries a de nouveaux temps.
- [timeseries.set](8_timeseries/timeseries.set.md) - Définit les valeurs des propriétés d'un timeseries.
- [timeseries.setabstime](8_timeseries/timeseries.setabstime.md) - Définit la date de début absolue des temps d'échantillon.
- [timeseries.setinterpmethod](8_timeseries/timeseries.setinterpmethod.md) - Définit la méthode d'interpolation.
- [timeseries.setuniformtime](8_timeseries/timeseries.setuniformtime.md) - Définit un vecteur de temps a pas uniforme.
- [timeseries.std](8_timeseries/timeseries.std.md) - Écart-type des données d'un timeseries.
- [timeseries.sum](8_timeseries/timeseries.sum.md) - Somme des données d'un timeseries.
- [timeseries.synchronize](8_timeseries/timeseries.synchronize.md) - Synchronise deux objets timeseries ou plus.
- [timeseries.times](8_timeseries/timeseries.times.md) - Multiplication élément par élément des données timeseries.
- [timeseries.uminus](8_timeseries/timeseries.uminus.md) - Change le signe des données timeseries.
- [timeseries.uplus](8_timeseries/timeseries.uplus.md) - Plus unaire pour les données d'un timeseries.
- [timeseries.var](8_timeseries/timeseries.var.md) - Variance des données d'un timeseries.
- [timeseries](8_timeseries/timeseries.md) - Crée des données de série temporelle.
- [tscollection.addsampletocollection](8_timeseries/tscollection.addsampletocollection.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.addts](8_timeseries/tscollection.addts.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.delsamplefromcollection](8_timeseries/tscollection.delsamplefromcollection.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.display](8_timeseries/tscollection.display.md) - Affiche un objet tscollection.
- [tscollection.get](8_timeseries/tscollection.get.md) - Fonction pour objets de série temporelle.
- [tscollection.getabstime](8_timeseries/tscollection.getabstime.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.getsampleusingtime](8_timeseries/tscollection.getsampleusingtime.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.gettimeseriesnames](8_timeseries/tscollection.gettimeseriesnames.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.horzcat](8_timeseries/tscollection.horzcat.md) - Fonction pour objets de série temporelle.
- [tscollection.loadobj](8_timeseries/tscollection.loadobj.md) - Restaure un objet tscollection depuis des données sauvegardées.
- [tscollection.properties](8_timeseries/tscollection.properties.md) - Fonction pour objets de série temporelle.
- [tscollection.removets](8_timeseries/tscollection.removets.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.resample](8_timeseries/tscollection.resample.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.set](8_timeseries/tscollection.set.md) - Fonction pour objets de série temporelle.
- [tscollection.setTimeseriesName](8_timeseries/tscollection.setTimeseriesName.md) - Fonction pour objets de série temporelle.
- [tscollection.setabstime](8_timeseries/tscollection.setabstime.md) - Fonction utilitaire pour les séries temporelles.
- [tscollection.settimeseriesnames](8_timeseries/tscollection.settimeseriesnames.md) - Fonction pour objets de série temporelle.
- [tscollection.vertcat](8_timeseries/tscollection.vertcat.md) - Fonction pour objets de série temporelle.
- [tscollection](8_timeseries/tscollection.md) - Crée une collection de séries temporelles alignées.
- [tsdata.datametadata](8_timeseries/tsdata.datametadata.md) - Fonction pour objets de série temporelle.
- [tsdata.event](8_timeseries/tsdata.event.md) - Fonction pour objets de série temporelle.
- [tsdata.interpolation](8_timeseries/tsdata.interpolation.md) - Fonction pour objets de série temporelle.
- [tsdata.qualmetadata](8_timeseries/tsdata.qualmetadata.md) - Fonction pour objets de série temporelle.
- [tsdata.timemetadata](8_timeseries/tsdata.timemetadata.md) - Fonction pour objets de série temporelle.

