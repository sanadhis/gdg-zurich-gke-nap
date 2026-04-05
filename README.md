# gdg-zurich-gke-nap
Playground for my session at GDG Zürich in April 2026.

This repo contains the set up for the GKE NAP with Custom ComputeClass demo I present during GDG Zürich meetup in April 2026.

## Pre-demo setup
1. Load the environment:
```bash
source env.sh
```
2. Create state bucket
```bash
pushd terraform/state-bucket
tofu init
tofu apply -auto-approve
popd
```
3. Prepare GKE cluster
```bash
pushd terraform/gke
tofu init
tofu apply -auto-approve
popd
```
4. Prepare the mock application
```bash
pushd app
make build
make push
popd
```

## Demo setup
1. Load the environment:
```bash
source env.sh
```
2. Prepare kubectl context:
```bash
./update-context.sh
```
3. Create both compute classes
```bash
pushd k8s
./apply.sh computeclasses
popd
```
4. Deploy the application and scale up (and adjust):
```bash
pushd k8s
kubectl apply -k deployment
popd
```
