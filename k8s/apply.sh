#!/bin/bash

kustomize build $1 | envsubst | kubectl apply -f -
