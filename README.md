# Molecule container images

[Molecule](https://github.com/ansible/molecule), the testing framework for Ansible roles, playbooks and collections, packaged as a multi-arch container image. Built on the official `python:alpine` image with the Docker driver from [molecule-plugins](https://github.com/ansible-community/molecule-plugins), the Docker CLI, `git` and `openssh-client` included, and rebuilt for every upstream release.

## Usage

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock ghcr.io/its-me/molecule:latest test
```

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest Molecule release |
| `<version>` | Specific Molecule release (e.g. `26.12.0`) |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/molecule`](https://ghcr.io/its-me/molecule) |
| Docker Hub | [`1tsme/molecule`](https://hub.docker.com/r/1tsme/molecule) |
| Quay.io | [`quay.io/itsme/molecule`](https://quay.io/repository/itsme/molecule) |

## How it's built

- A daily check (00:00 UTC) dispatches the release workflow for every stable [Molecule release](https://github.com/ansible/molecule/releases) that has no tag in this repository yet
- The release workflow builds each platform, pushes it by digest to GHCR, assembles a multi-arch manifest, then copies it to Docker Hub and Quay.io
- The repository tag is created once the release is published everywhere, so a failed release is retried by the next check
- `latest` only moves when the built version is the newest upstream release

## License

[MIT](LICENSE)
