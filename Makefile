PROJECT_ID ?= $(error Set PROJECT_ID, e.g. make deploy PROJECT_ID=my-project)
REGION     ?= europe-central1
SERVICE    ?= openelwynn-server
IMAGE      ?= isangeles/openelwynn-server:latest
IGNITE     ?= 0

.PHONY: setup deploy logs url delete

# Enable required GCP APIs (run once per project)
setup:
	gcloud services enable run.googleapis.com artifactregistry.googleapis.com cloudbuild.googleapis.com \
		--project=$(PROJECT_ID)

# Deploy the Docker image from Docker Hub to Cloud Run
deploy:
	gcloud run deploy $(SERVICE) \
		--image=$(IMAGE) \
		--port=8000 \
		--region=$(REGION) \
		--project=$(PROJECT_ID) \
		--allow-unauthenticated \
		--session-affinity \
		--timeout=3600 \
		--min-instances=1 \
		--memory=512Mi \
		--cpu=1 \
		--set-env-vars IGNITE=$(IGNITE)

# Stream live logs from the running service
logs:
	gcloud run services logs tail $(SERVICE) \
		--region=$(REGION) \
		--project=$(PROJECT_ID)

# Print the public service URL
url:
	@gcloud run services describe $(SERVICE) \
		--region=$(REGION) \
		--project=$(PROJECT_ID) \
		--format="value(status.url)"

# Delete the Cloud Run service
delete:
	gcloud run services delete $(SERVICE) \
		--region=$(REGION) \
		--project=$(PROJECT_ID)
