#!/bin/bash

# Set kubeconfig to use kind cluster (avoids conflicts with cloud/AWS clusters)
export KUBECONFIG=~/.kube/config-kind-local

# Verify kind cluster is running
if ! docker ps | grep -q "cvl-local-control-plane"; then
    echo "❌ Kind cluster 'cvl-local' is not running!"
    echo "Please start it first or create it with: kind create cluster --name cvl-local"
    exit 1
fi

# Verify we can connect to the cluster
if ! kubectl get nodes &>/dev/null; then
    echo "❌ Cannot connect to kind cluster!"
    echo "Check that your kubeconfig is correct at: $KUBECONFIG"
    exit 1
fi

echo "✅ Connected to kind cluster: cvl-local"
echo "🚀 Starting devspace..."
echo ""

# Start devspace development environment
devspace dev
