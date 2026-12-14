
## Une charge de travail = un Pod

#### À partir de la documentation et de vos tests, schématisez la communication entre votre navigateur et l'application.

```
[Navigateur]  --->  localhost:<port-hôte>
                         │
                         ▼  (tunnel TCP local)
              [Client kubectl port-forward]
                         │
                         ▼  (requête HTTPS / SPDY / WebSocket)
                 [API Server Kubernetes]
                         │
                         ▼  (connexion vers le nœud)
                 [Kubelet du Nœud]
                         │
                         ▼  (réseau local du Pod)
                 [Pod] ──▶️ [Conteneur : <port-conteneur>]
                                  │
                                  ▼
                             [Application]
``` 

## Déploiement replicaset

#### Que pouvez-vous observer ?

Lorsqu'on supprieme un pod, le replicaset en recréer un nouveau

#### Pourquoi on a fait ça ?

On crée un Service qu'on expose afin d'obtenir un point d'entrée réseau stable (adresse IP fixe et nom DNS) accessible depuis l'extérieur du cluster, sans dépendre des adresses IP éphémères des Pods.


#### Schématisez dans un nouveau schéma, la communication entre votre navigateur et l'application.

```
[Navigateur]  --->  http://localhost:<port-hôte>
                         │
                         ▼  (tunnel TCP local)
          [Client kubectl port-forward svc/<nom-du-svc>]
                         │
                         ▼  (requête HTTPS / tunnel vers le cluster)
                 [API Server Kubernetes]
                         │
                         ▼  (point d'entrée stable / VIP)
              [Service : <nom-du-svc>]
               /         │          \
              /  (Load Balancing)    \
             ▼           ▼            ▼
         [Pod 1]      [Pod 2]      [Pod 3]   <── Gérés par le ReplicaSet
        (App :port)  (App :port)  (App :port)      (3 instances jetables)
```

## Liveness Probe

#### Que se passe-t-il ?
Liveness sert à voir l'état du pod. Lorsque le code de retour de la livenessProbe passe en erreur sur /healthy (sur localhost --> Liveness Probe), Kubernetes effectue 3 vérifications espacées de 10 secondes (periodSeconds: 10, failureThreshold: 3). Au bout de 3 échecs consécutifs (~30 s), le kubelet tue et redémarre le conteneur : dans kubectl get pods -w, le Pod garde le même nom mais son compteur RESTARTS augmente. Ce redémarrage coupe la session port-forward et réinitialise kuard à son état sain par défaut (200 OK)

## Requests & Limits
Quelle est la qualité de service de votre pod (QoS) ? Comment peut-on en être sûr (trouver via kubectl le paramètre qui contient cette information)

Après mise en place des limites du Pod, on obtient grace à la commande 'kubectl describe pod <nom du pod>' la valeur de QoS Class : Guaranteed.

Lorsque dans l'onglet memory, on alloue de la mémoire jusqu'à dépasser la limite. On remarque que le conteneur est tué par manque de mémoire (OOMKilled), le compteur RESTARTS du Pod augmente (et le statut peut passer par OOMKilled ou CrashLoopBackOff si l'erreur se répète).

