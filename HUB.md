<!-- Molecule container images: testing framework for Ansible roles, playbooks and collections -->

# Molecule container images

[Molecule](https://github.com/ansible/molecule), the testing framework for Ansible roles, playbooks and collections, packaged as a multi-arch container image. Built on the official `python:alpine` image with the Docker driver from [molecule-plugins](https://github.com/ansible-community/molecule-plugins), the Docker CLI, `git` and `openssh-client` included, and rebuilt for every upstream release.

Source: [github.com/its-me/image.molecule](https://github.com/its-me/image.molecule)

## Usage

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock 1tsme/molecule:latest test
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

## License

[MIT](https://github.com/its-me/image.molecule/blob/main/LICENSE)
