# virt-cc-sqr-TENA_FRANCIA

Dans le cluster Kubernetes, supprimez le namespace que vous aviez créer en TD et créer en un nouveau au format nombinôme1-nombinôme2 et configurer le en namespace par défault (cf. Intro du TD Kubernetes)

Sur nos VM wsl 
```
kubectl get namespace                                                               #voir les espaces existants
kubectl delete namespace theo                                                       #suppression de l'espace de theo pour laisser la place au nouveau
kubectl create namespace portaz-moncayola-tena-francia                              #format nombinôme1-nombinôme2 (les '_' ne sont pas acceptés)
kubectl config set-context --current --namespace=portaz-moncayola-tena-francia      #namespace par défault
```

