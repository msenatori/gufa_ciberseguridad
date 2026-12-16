---
original: 9644e59f84e1
---
# Fictional grocery store

Only your own synthetic files. Do not use real accounts, downloaded packages or administrator privileges. You need Linux or macOS with Bash, tar with gzip and sha256sum or shasum. No connection is needed for the local practice.

From the root of your copy of the program:

```sh
cd ./materias/intro-seguridad/labs/03-riesgo
bash preparar.sh
cd ./trabajo
ls
```

If the setup fails, do not continue. The generator leaves three lists in `datos/`, two packages, the closing, the record of approved changes, a map, a form and the empty folder `ensayo/`. The practice says what can be changed. Do not edit the control stamp.

From `trabajo/`, after writing down your prediction:

```sh
bash ../check.sh
```

To repeat, leave trabajo and move that whole folder to another place of your own before preparing another round. Do not mix files between rounds.

## Optional container

From the lab folder, before preparing a round. Building the image requires a network. The practice session runs without a network.

```sh
docker build -t almacen-local .
mkdir -p trabajo
docker run --rm -it --network none --user "$(id -u):$(id -g)" -v "$PWD/trabajo:/almacen/trabajo" almacen-local
```

Inside, run `bash preparar.sh` and `cd ./trabajo`. You can edit the form from outside. To leave, type `exit`.

## Maintenance

From the lab, `bash probar.sh` prepares and solves a temporary round without touching the student's folder. The checker verifies the local result, not authorship, the quality of the matrix or the order of the steps.
