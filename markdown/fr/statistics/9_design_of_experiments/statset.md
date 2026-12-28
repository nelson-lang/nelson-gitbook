# statset

Créer ou modifier des structures d'options statistiques.

## 📝 Syntaxe

- options = statset()
- options = statset(statfun)
- options = statset(Name, Value, ...)
- options = statset(oldOptions, Name, Value, ...)

## 📥 Argument d'entrée

- statfun - nom de fonction statistique utilisé pour initialiser les valeurs par défaut, par exemple 'kmeans'.
- Name, Value - noms d'options et valeurs. Les noms peuvent être abrégés lorsque l'abréviation est unique.
- oldOptions - structure scalaire d'options existante à modifier ou fusionner.

## 📤 Argument de sortie

- options - structure scalaire contenant les champs d'options statistiques.

## 📄 Description


<b>statset</b> crée une structure scalaire avec des options statistiques communes. La structure peut être transmise aux fonctions qui acceptent un argument nom-valeur <b>Options</b>. 

Les champs d'options parallèles et de flux sont acceptés par les fonctions statistiques qui les prennent en charge. L'exécution peut rester séquentielle lorsqu'une fonction n'utilise pas d'évaluation parallèle. <b>Streams</b> peut contenir un objet <b>RandStream</b> ou un tableau de cellules de flux.

## Fonction(s) utilisée(s)


    statget
    kmeans
  

## 💡 Exemples

Créer les options par défaut pour kmeans.

```matlab
opts = statset('kmeans');
opts.Display
opts.MaxIter
```
Modifier une structure d'options et l'utiliser avec kmeans.

```matlab
X = [0 0; 0 1; 5 5; 5 6];
opts = statset('kmeans', 'Display', 'final', 'MaxIter', 20);
[idx, C] = kmeans(X, 2, 'Start', [0 0; 5 5], 'Options', opts)
```
Définir les champs d'options parallèles.

```matlab
opts = statset('UseParallel', true, 'UseSubstreams', true, 'Streams', {});
statget(opts, 'UseParallel')
```
