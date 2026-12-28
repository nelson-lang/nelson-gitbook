# gpuDevice

Interroge le périphérique GPU sélectionné.

## 📝 Syntaxe

- d = gpuDevice()
- d = gpuDevice(index)
- wait(d)
- reset(d)

## 📤 Argument de sortie

- d - un objet parallel.gpu.GPUDevice décrivant le périphérique GPU sélectionné.

## 📄 Description


<b>d = gpuDevice()</b> renvoie un objet <b>parallel.gpu.GPUDevice</b> décrivant le périphérique GPU sélectionné, avec les propriétés en lecture seule suivantes : 

<b>Index</b> : l'indice du périphérique. 

<b>Name</b> : le nom de l'adaptateur. 

<b>Vendor</b> : le fabricant du matériel. 

<b>Architecture</b> : l'architecture du périphérique. 

<b>Backend</b> : le backend graphique utilisé (Vulkan, Metal ou D3D12). 

<b>MaxBufferSize</b> : la taille maximale en octets d'un tampon unique du périphérique. 

<b>MaxThreadsPerBlock</b>, <b>MaxThreadBlockSize</b> et <b>MaxGridSize</b> : le nombre maximal de fils d'un groupe de travail, en tout puis selon x, y et z, et le nombre maximal de groupes selon chaque dimension d'un lancement. 

<b>AllocatedBytes</b> et <b>PooledBytes</b> : les octets tenus par les gpuArray vivants, et ceux gardés pour être réutilisés. Nelson les compte lui-même, le back-end ne donnant pas la mémoire libre. 

<b>DiskCacheFolder</b> et <b>DiskCacheBytes</b> : le dossier où les noyaux compilés et les choix mesurés sont gardés d'une session à l'autre (dans le dossier des préférences, un sous-dossier par périphérique), et sa taille en octets. Grâce à ce cache, les premiers appels d'une session évitent la compilation des noyaux. 

<b>reset(d)</b> libère les tampons gardés pour réutilisation et les noyaux compilés, et vide le cache disque. Les gpuArray sont conservés. 

<b>wait(d)</b> rend la main quand toutes les commandes envoyées au périphérique sont terminées. Les appels GPU sont asynchrones : un chronomètre arrêté sans <b>wait(gpuDevice)</b> mesure le temps de mise en file du calcul, pas son exécution. Utilisez <b>gputimeit</b> pour chronométrer une fonction. 

Une erreur est déclenchée lorsqu'aucun périphérique GPU compatible n'est disponible.

## 💡 Exemple



```matlab
if canUseGPU()
  d = gpuDevice()
  a = gpuArray(rand(2000, 'single'));
  tic; b = a * a; wait(d); toc
end
```


## 🔗 Voir aussi

[gpuDeviceCount](../gpu_engine/gpuDeviceCount.md), [gputimeit](../gpu_engine/gputimeit.md), [canUseGPU](../gpu_engine/canUseGPU.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
