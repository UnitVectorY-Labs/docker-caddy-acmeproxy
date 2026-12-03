# docker-caddy-acmeproxy

Multi-architecture Docker image for [Caddy](https://caddyserver.com/) built with the [caddy-dns/acmeproxy](https://github.com/caddy-dns/acmeproxy) DNS-01 provider module.

## Overview

This project packages the official `caddy:2` image with `github.com/caddy-dns/acmeproxy` compiled in via `xcaddy`, enabling Caddy to solve ACME DNS-01 challenges through any `acmeproxy` / `httpreq`-compatible DNS proxy endpoint. Images are built for both `amd64` and `arm64` architectures and published to GitHub Container Registry.

## How It Works

- A scheduled GitHub Actions workflow builds the Docker image weekly and on every push to `main` that modifies the `Dockerfile` or workflow.
- Each architecture is built natively on its corresponding runner (`ubuntu-24.04` for amd64, `ubuntu-24.04-arm` for arm64) and combined into a multi-arch manifest (`ghcr.io/unitvectory-labs/docker-caddy-acmeproxy:current`).

## Example Caddyfile

```caddyfile
{
	acme_dns acmeproxy https://dns-proxy.example.com {
		username {env.ACMEPROXY_USERNAME}
		password {env.ACMEPROXY_PASSWORD}
	}
}

app.example.com {
	reverse_proxy app:8080
}
```

## Example Run Command

```bash
docker run -d --rm \
  --pull=always \
  --name caddy \
  -p 80:80 \
  -p 443:443 \
  -e ACMEPROXY_USERNAME=my-client \
  -e ACMEPROXY_PASSWORD=my-secret \
  -v "$PWD/Caddyfile:/etc/caddy/Caddyfile:ro" \
  -v "$PWD/data:/data" \
  ghcr.io/unitvectory-labs/docker-caddy-acmeproxy:current
```
