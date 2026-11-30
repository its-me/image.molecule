# molecule

[Molecule](https://github.com/ansible/molecule) packaged as a multi-arch Docker image, built on the official `python:alpine` image with the Docker driver from [molecule-plugins](https://github.com/ansible-community/molecule-plugins), the Docker CLI, `git` and `openssh-client` included.

## Usage

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock ghcr.io/its-me/molecule:latest test
```

## Tags

| Tag | Description |
|---|---|
| `latest` | Latest molecule release |
| `X.Y.Z` | Specific molecule version |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Repository |
|---|---|
| GitHub Container Registry | [ghcr.io/its-me/molecule](https://ghcr.io/its-me/molecule) |
| Docker Hub | [hub.docker.com/r/1tsme/molecule](https://hub.docker.com/r/1tsme/molecule) |
| Quay.io | [quay.io/repository/itsme/molecule](https://quay.io/repository/itsme/molecule) |

## License

[MIT](LICENSE)
