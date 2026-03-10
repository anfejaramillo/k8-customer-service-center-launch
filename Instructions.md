# PostgreSQL Deployment on Minikube

This guide describes the steps required to deploy a **PostgreSQL
instance** in a **Minikube Kubernetes environment** using configuration
files for storage, deployment, and services.

------------------------------------------------------------------------

## 1. Initialize Minikube Environment

Start your local Kubernetes cluster using Minikube.

``` bash
minikube start
```

------------------------------------------------------------------------

## 2. Create ConfigMap for PostgreSQL

Apply the configuration file that contains environment variables or
configuration parameters required by PostgreSQL. Also create the configmap
for init script of DB

``` bash
kubectl apply -f postgres-configmap.yaml
kubectl create configmap postgres-init-db --from-file=./init.sql
```

### Verify ConfigMap Creation

``` bash
kubectl get configmap
```

------------------------------------------------------------------------

## 3. Create Persistent Storage

Create a **PersistentVolume (PV)** and a **PersistentVolumeClaim (PVC)**
to store PostgreSQL data persistently.

### Create the PersistentVolume

``` bash
kubectl apply -f psql-pv.yaml
```

### Create the PersistentVolumeClaim

``` bash
kubectl apply -f psql-claim.yaml
```

### Verify Storage Resources

``` bash
kubectl get pv
kubectl get pvc
```

------------------------------------------------------------------------

## 4. Create PostgreSQL Deployment

Deploy the PostgreSQL container using a Kubernetes deployment
configuration.

``` bash
kubectl apply -f ps-deployment.yaml
```

### Verify Deployment

``` bash
kubectl get deployments
```

------------------------------------------------------------------------

## 5. Create Kubernetes Service

Expose PostgreSQL inside the cluster using a **ClusterIP service**.

``` bash
kubectl apply -f ps-service.yaml
```

### Verify Service

``` bash
kubectl get svc
```

------------------------------------------------------------------------

## 7. Configure initial DB

Execute initial DB script

``` bash
kubectl exec -it <POSTGRES POD NAME> -- bash -c "psql -U postgres -d systemdomain < /docker-entrypoint-initdb.d/init.sql"
```

------------------------------------------------------------------------

## 8. Apply deploy for web server

Create image for web server, copy with minikube, and do the deployment

``` bash
mvn clean install -DskipTests
docker build -t app-systemdomain:0.5 .
minikube image load app-systemdomain:0.5
kubectl apply -f microservice-deployment.yaml
```

------------------------------------------------------------------------

## 9. Create Kubernetes Service for WebServer

Expose PostgreSQL inside the cluster using a **ClusterIP service**.

``` bash
kubectl apply -f sb-service.yaml
```

### Verify Service

``` bash
kubectl get svc
```

------------------------------------------------------------------------

## 9. Obtain Local Access URL for Postgres and WebServer

Retrieve the service URL using Minikube.

``` bash
minikube service postgres
minikube service sb-svc
```

Minikube will display the **local URL and port** in the console.

Once the port appears, the PostgreSQL service is ready to use.
