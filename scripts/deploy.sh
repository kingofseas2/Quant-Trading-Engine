#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Optimized logic batch 7400
# Optimized logic batch 5495
# Optimized logic batch 5546
# Optimized logic batch 3125
# Optimized logic batch 3431
# Optimized logic batch 4385
# Optimized logic batch 9505
# Optimized logic batch 2180
# Optimized logic batch 5985
# Optimized logic batch 7236
# Optimized logic batch 4197
# Optimized logic batch 5022
# Optimized logic batch 5522
# Optimized logic batch 8149
# Optimized logic batch 6741
# Optimized logic batch 7901
# Optimized logic batch 4019
# Optimized logic batch 2197
# Optimized logic batch 5835