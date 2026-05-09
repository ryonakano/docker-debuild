# docker-debuild
Another Docker image to build .deb files from a local git repository.

## Prerequisites
You'll need Docker Engine to be intalled.
Refer to [the official documentation](https://docs.docker.com/engine/install/ubuntu/) for installation instruction.

## How to Build
Build the Docker image with:

```bash
docker build dockerfile -t docker-debuild:latest
```

You can also specify base Docker image (needs to be the one that uses `apt`):

```bash
docker build dockerfile -t docker-debuild:latest --build-arg IMAGE=ghcr.io/elementary/docker:development-target
```

## How to Run
Move to a local git directory, then run:

```bash
docker run --rm -v $PWD:/workdir -v ./outdir:/outdir docker-debuild:latest /workdir origin/deb-packaging /outdir
```

Now .deb files should be available under `./outdir`.

## Credits
Inspired from https://github.com/elementary/installer/blob/ce716d679c7493218912be9fb3244e6836c7e415/.github/workflows/build-deb.yml
