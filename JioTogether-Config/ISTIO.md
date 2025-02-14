# Installing Istio on Google Kubernetes Engine (GKE) Using Helm (Without Fleet)

## Overview

This guide explains how to install Istio on **Google Kubernetes Engine (GKE)** using **Helm**, without relying on **Fleet-based Service Mesh** (Anthos Service Mesh). By default, GKE prefers `istioctl install`, but this method allows a full Helm-based installation.

---

## Prerequisites

Before installing Istio, ensure you have:

- A **GKE cluster** (Standard or Autopilot)
- **kubectl** configured for your cluster
- **Helm 3** installed:
  ```sh
  curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
  ```
- Istio Helm repository added:
  ```sh
  helm repo add istio https://istio-release.storage.googleapis.com/charts
  helm repo update
  ```

---

## Installation Steps

### 1️⃣ Install Istio Base (CRDs)

First, install the **Custom Resource Definitions (CRDs)**:

```sh
helm install istio-base istio/base -n istio-system --create-namespace
```

### 2️⃣ Install Istiod (Control Plane)

Deploy the Istio **control plane (Istiod)** while disabling GKE-specific settings:

```sh
helm install istiod istio/istiod -n istio-system \
    --set meshConfig.defaultConfig.proxyMetadata.PROXY_XDS_VIA_AGENT="false" \
    --set values.global.proxy.env.PROXY_XDS_VIA_AGENT="false"
```

> **Note:** To enable access logging, you need to edit the values.yaml file before installing Istiod.

1. Locate the meshConfig key in the values.yaml file.
2. Add the following line under meshConfig to enable access logs:

```
meshConfig:
  accessLogFile: /dev/stdout
```

### 3️⃣ Install Istio Ingress Gateway (Optional)

If you need an **Ingress Gateway**, install it separately:

```sh
helm install istio-ingressgateway istio/gateway -n istio-system \
    --set global.istioNamespace=istio-system \
    --set service.type=LoadBalancer
```

> **Note:** If using **GKE Autopilot**, you may need to add an annotation:

```sh
kubectl annotate service istio-ingressgateway -n istio-system cloud.google.com/load-balancer-type="External"
```

---

## Verification

Check if Istio components are running:

```sh
kubectl get pods -n istio-system
```

Expected output:

```
NAME                                     READY   STATUS    RESTARTS   AGE
istio-base-xxxxx                         1/1     Running   0          1m
istiod-xxxxx                             1/1     Running   0          1m
istio-ingressgateway-xxxxx               1/1     Running   0          1m
```

---

## Troubleshooting

### 🔴 Image Pull Issues (`ImagePullBackOff`)

If pods fail to start, check logs:

```sh
kubectl describe pod <pod-name> -n istio-system
```

Ensure your nodes have **internet access** or use a private registry.

### 🔴 Load Balancer Not Creating External IP

If using **Autopilot**, you may need this annotation:

```sh
kubectl annotate service istio-ingressgateway -n istio-system cloud.google.com/load-balancer-type="External"
```

### 🔴 Helm Install Fails (`must either provide a name or specify --generate-name`)

Ensure the command includes a **release name**:

```sh
helm install istiod istio/istiod -n istio-system
```

---

## Conclusion

You have successfully installed Istio **on GKE without Fleet** using Helm! 🎉

### Next Steps

- Enable **mTLS**: `kubectl apply -f security/policy.yaml`
- Configure **Ingress Routes**: `kubectl apply -f gateway.yaml`
- Set up **Observability** with Prometheus & Grafana

For more Istio configurations, check the [Istio Docs](https://istio.io/latest/docs/).

🚀 **Happy Networking!**

