# compiler.runtime.Dependencies

Inspecter les fichiers runtime sélectionnés.

## 📝 Syntaxe

- dependencies = result.RuntimeDependencies
- required = dependencies.Required
- optional = dependencies.Optional

## 📄 Description


Les résultats des constructions autonomes renvoient cet objet. L'obtenir via result.RuntimeDependencies plutôt que l'instancier directement. Required et Optional sont des propriétés tables en lecture seule. 

Dans Nelson, ces tables utilisent les colonnes Source, RelativePath et SHA256. Source est un nom absolu sur la machine de build ; RelativePath est sa destination dans le runtime sélectionne ; SHA256 est l'empreinte capturée. 

Required contient la fermeture des bibliothèques natives, les fichiers des modules retenus, les ressources et les notices de redistribution de l'instantané runtime. Optional est vide pour la fermeture minimale, car aucun fichier runtime facultatif supplémentaire n'est sélectionné. 

Ces tables décrivent des exigences en fichiers, pas un runtime installe ou un installateur. L'ordre de démarrage des modules et les inventaires générés appartiennent à l'instantané interne ; ce ne sont pas des lignes de fichiers copies supplémentaires. 

L'instantané est capturé au build sans copier le runtime. Les sources peuvent ensuite changer ou disparaitre. Les consommateurs doivent les vérifier avant distribution ; les empreintes ne sont pas des signatures et les tables peuvent reveler des chemins locaux. 

Le rapport buildresult.json conserve cet inventaire et l'ordre des modules nécessaires a la préparation de la distribution. Fusionner des rapports exige les mêmes architecture, version de runtime, identité du moteur et ordre de démarrage. Les sources runtime doivent encore correspondre aux empreintes capturées avant copie ; les identités de destination en conflit sont refusées.


## 🔗 Voir aussi

[compiler.build.standaloneApplication](../compiler/compiler.build.standaloneApplication.md), [compiler.build.StandaloneApplicationOptions](../compiler/compiler.build.StandaloneApplicationOptions.md), [compiler_build_tutorial](../compiler/compiler_build_tutorial.md).
<!--
## 👤 Auteur

Allan CORNET
-->
