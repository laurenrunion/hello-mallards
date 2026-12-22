# hello-mallards

Demo app for the Mallards platform. A one-page site: a message on a colored background,
plus the version and which pod served it.

- `Dockerfile` + `default.conf.template`: the image (nginx, non-root, port 8080)
- `.github/workflows/release.yaml`: pushing a `v*` tag builds and pushes `ghcr.io/<owner>/hello-mallards:<tag>`
- `kustomization.yaml`, `deployment.yaml`, `service.yaml`: what the platform deploys

## Setup (one time)

1. Replace `REPLACE_ME` in `deployment.yaml` with your GitHub user/org (lowercase).
2. Create a **public** GitHub repo named `hello-mallards` and push this folder to it.
3. Tag and push: `git tag v1.0.0 && git push origin v1.0.0`
4. Wait for the "Release image" action to go green.
5. GitHub → your profile/org → Packages → `hello-mallards` → Package settings →
   Change visibility → **Public** (otherwise EKS can't pull it: `ImagePullBackOff`).

## Test locally (optional)

```bash
docker build -t hello-mallards .
docker run --rm -p 8080:8080 -e BG_COLOR="#16a34a" hello-mallards
# open http://localhost:8080
```

## Onboard it

Mallards deploy repo → Actions → **Onboard App** → Run workflow:

| Field | Value |
|---|---|
| repo_url | `https://github.com/<you>/hello-mallards` |
| version | `v1.0.0` |
| app_name | `hello-mallards` |

## Upgrade (v1.1.0)

1. In `deployment.yaml`: `BG_COLOR` → `"#16a34a"`, `APP_VERSION` → `"v1.1.0"`, image tag → `v1.1.0`
2. Commit, `git tag v1.1.0 && git push origin main v1.1.0`
3. PR in the deploy repo: `prod/applications/hello-mallards/kustomization.yaml` `?ref=v1.0.0` → `?ref=v1.1.0`
