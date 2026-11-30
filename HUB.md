<!-- Testing framework for Ansible roles, playbooks and collections -->

# molecule

[Molecule](https://github.com/ansible/molecule) packaged as a multi-arch Docker image, built on the official `python:alpine` image with the Docker driver from [molecule-plugins](https://github.com/ansible-community/molecule-plugins), the Docker CLI, `git` and `openssh-client` included.

Source: [github.com/its-me/image.molecule](https://github.com/its-me/image.molecule)

## Usage

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock 1tsme/molecule:latest test
```

## Tags

| Tag | Description |
|---|---|
| `latest` | Latest molecule release |
| `X.Y.Z` | Specific molecule version |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

- [GitHub Container Registry](https://ghcr.io/its-me/molecule)
- [Docker Hub](https://hub.docker.com/r/1tsme/molecule)
- [Quay.io](https://quay.io/repository/itsme/molecule)

## License

[MIT](https://github.com/its-me/image.molecule/blob/main/LICENSE)
