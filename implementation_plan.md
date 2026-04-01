# Launching Kafka Microservices on Minikube

This plan outlines the steps required to start the microservices architecture using Minikube. We will build the container images for each service and deploy them along with the necessary Kafka infrastructure.

## User Review Required

> [!IMPORTANT]
> Minikube will be started using the default driver (likely Docker on this system). This will consume significant CPU and RAM resources.

## Proposed Changes

### Infrastructure Setup

#### [ACTION] Start Minikube
- Run `minikube start` to initialize the local Kubernetes cluster.

### Image Building & Loading

We will build the Docker images for all microservices using the existing multi-stage Dockerfiles.

#### [ACTION] Build Eureka Server Image
- Run `minikube image build -t eureka-server:latest ./eureka-server`

#### [ACTION] Build API Gateway Image
- Run `minikube image build -t api-gateway:latest ./api-gateway`

#### [ACTION] Build Parcour Client Image
- Run `minikube image build -t parcour-client:latest ./parcour-client`

#### [ACTION] Build Parcour Conseiller Image
- Run `minikube image build -t parcour-conseiller:latest ./parcour-conseiller`

### Deployment

We will apply the Kubernetes manifests in a specific order to ensure dependencies are met.

#### [ACTION] Deploy Kafka Infrastructure
- Run `kubectl apply -f k8s/kafka-infra.yaml`
- This includes Zookeeper, Kafka, and Kafka UI.

#### [ACTION] Deploy Microservices
- Run `kubectl apply -f k8s/eureka-server.yaml`
- Run `kubectl apply -f k8s/api-gateway.yaml`
- Run `kubectl apply -f k8s/parcour-client.yaml`
- Run `kubectl apply -f k8s/parcour-conseiller.yaml`

## Open Questions

- **Minikube Resources**: Do you want to limit the CPU/Memory allocated to Minikube (e.g., `--cpus 4 --memory 8192`)?
- **Namespace**: Should we deploy to a specific namespace or stay in `default`?

## Verification Plan

### Automated Verification
- Check pod status: `kubectl get pods`
- Verify service endpoints: `kubectl get svc`

### Manual Verification
- Access Eureka Dashboard via `minikube service eureka-server --url`
- Access Kafka UI via `minikube service kafka-ui --url`
- Test the API Gateway endpoint.
