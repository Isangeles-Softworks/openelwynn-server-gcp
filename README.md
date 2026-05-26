# OpenElwynn Server — GCP

Deploys the [OpenElwynn](https://github.com/isangeles-softworks/openelwynn) game server to [Cloud Run](https://cloud.google.com/run) using the [`isangeles/openelwynn-server`](https://hub.docker.com/r/isangeles/openelwynn-server) Docker image.

## Prerequisites

- [gcloud CLI](https://cloud.google.com/sdk/docs/install) installed and authenticated (`gcloud auth login`)
- A GCP project with billing enabled

## Usage

**1. Enable required APIs** (once per project):
```
make setup PROJECT_ID=your-project-id
```

**2. Deploy:**
```
make deploy PROJECT_ID=your-project-id
```

This builds the Docker image via Cloud Build and deploys it to Cloud Run in a single step. On first run it takes ~2 minutes. The service URL is printed at the end.

**3. Get the service URL:**
```
make url PROJECT_ID=your-project-id
```

Connect to the server at `wss://<url>/`, port `443`.

**4. Stream logs:**
```
make logs PROJECT_ID=your-project-id
```

**5. Tear down:**
```
make delete PROJECT_ID=your-project-id
```

## Configuration

Override any default via `make` variables:

| Variable     | Default                              | Description                                                 |
|--------------|--------------------------------------|-------------------------------------------------------------|
| `PROJECT_ID` | *(required)*                         | GCP project ID                                              |
| `REGION`     | `us-central1`                        | Cloud Run region                                            |
| `SERVICE`    | `openelwynn-server`                  | Cloud Run service name                                      |
| `IMAGE`      | `isangeles/openelwynn-server:latest` | Docker Hub image to deploy                                  |
| `IGNITE`     | `0`                                  | Set to `1` to enable the Ignite option for the docker image |

Example:
```
make deploy PROJECT_ID=my-project REGION=europe-west1
```

## Notes

- `--min-instances=1` keeps one instance warm to avoid cold start delays when players connect.
- `--session-affinity` ensures WebSocket connections are routed to the same instance.
- `--timeout=3600` allows game sessions up to 1 hour; Cloud Run's maximum is 3600 seconds.
- The server ships with two default users — see [`isangeles/openelwynn-server`](https://hub.docker.com/r/isangeles/openelwynn-server) for credentials.

## Contact
* Isangeles <<ds@isangeles.dev>>

## License
Copyright 2026 Isangeles Softworks <<softworks@isangeles.dev>>

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU Affero General Public License for more details.
