#import "nelson_help.typ": *

= gpuDevice <gpu_engine:gpuDevice>

Interroge le périphérique GPU sélectionné.

== Syntaxe

- #raw("d = gpuDevice()");
- #raw("d = gpuDevice(index)");
- #raw("wait(d)");
- #raw("reset(d)");

== Argument de sortie

/ d: un objet parallel.gpu.GPUDevice décrivant le périphérique GPU sélectionné.

== Description

#strong[d \= gpuDevice()]; renvoie un objet #strong[parallel.gpu.GPUDevice]; décrivant le périphérique GPU sélectionné, avec les propriétés en lecture seule suivantes :

 #strong[Index]; : l'indice du périphérique.

 #strong[Name]; : le nom de l'adaptateur.

 #strong[Vendor]; : le fabricant du matériel.

 #strong[Architecture]; : l'architecture du périphérique.

 #strong[Backend]; : le backend graphique utilisé (Vulkan, Metal ou D3D12).

 #strong[MaxBufferSize]; : la taille maximale en octets d'un tampon unique du périphérique.

 #strong[MaxThreadsPerBlock];, #strong[MaxThreadBlockSize]; et #strong[MaxGridSize]; : le nombre maximal de fils d'un groupe de travail, en tout puis selon x, y et z, et le nombre maximal de groupes selon chaque dimension d'un lancement.

 #strong[AllocatedBytes]; et #strong[PooledBytes]; : les octets tenus par les gpuArray vivants, et ceux gardés pour être réutilisés. Nelson les compte lui-même, le back-end ne donnant pas la mémoire libre.

 #strong[DiskCacheFolder]; et #strong[DiskCacheBytes]; : le dossier où les noyaux compilés et les choix mesurés sont gardés d'une session à l'autre (dans le dossier des préférences, un sous-dossier par périphérique), et sa taille en octets. Grâce à ce cache, les premiers appels d'une session évitent la compilation des noyaux.

 #strong[reset(d)]; libère les tampons gardés pour réutilisation et les noyaux compilés, et vide le cache disque. Les gpuArray sont conservés.

 #strong[wait(d)]; rend la main quand toutes les commandes envoyées au périphérique sont terminées. Les appels GPU sont asynchrones : un chronomètre arrêté sans #strong[wait(gpuDevice)]; mesure le temps de mise en file du calcul, pas son exécution. Utilisez #strong[gputimeit]; pour chronométrer une fonction.

 Une erreur est déclenchée lorsqu'aucun périphérique GPU compatible n'est disponible.


== Exemple

``````matlab
if canUseGPU()
  d = gpuDevice()
  a = gpuArray(rand(2000, 'single'));
  tic; b = a * a; wait(d); toc
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuDeviceCount>)[gpuDeviceCount];, #nlink(<gpu_engine:gputimeit>)[gputimeit];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
