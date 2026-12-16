---
original: 3d84fb56f719
---
# Fictional fair

Use a local copy of the program, Linux or macOS, a terminal and Python 3.8 or later. You do not need a network, accounts or special permissions. Do not enter real data, signatures or a statement of acceptance in the lab.

From the root of the program:

```sh
cd materias/intro-seguridad/labs/04-ley-etica
sh preparar.sh
cd trabajo
cat pedidos.txt
```

If a step fails, stop. Each setup creates a synthetic variant. To repeat it with other requests, keep the previous folder under another name and prepare a new one. Do not change Python versions in the middle of an attempt. Edit only `ficha.txt`, in plain text. Do not change `serie` or `pedidos.txt`. The check rebuilds the case from the series; it does not check whether someone edited the instructions.

Replace the eight fields in the first line, in order, separated by spaces: role that authorizes, team, task, included table, excluded table, start, end and role that receives the query. Use the exact words from the note, without periods, and times as HH:MM. The verb is the one that describes the action on the rows. Mesa receives the queries.

The requests are independent alternatives on the same day. Keep their numbers and their order. If everything fits, write `encaja coincide` after the number. If something does not match, write `frenar` followed by the name of the column that prevents it: `equipo` (team), `cuadro` (table), `tarea` (task), `hora` (time) or `nota` (note). A revoked note is no longer valid for that request. These words only classify documents.

Before checking, write down your prediction. From `trabajo/`:

```sh
sh ../check.sh
```

If it fails, review the first difference it points out. The check does not read your wording or record acceptance.

## Optional container

As an alternative to local Python, start from the lab folder without an open round. Downloading the base image may require a network. The practice runs without a network and only shares the working folder.

```sh
docker build -t feria-local .
mkdir -p trabajo
docker run --rm -it --network none --user "$(id -u):$(id -g)" -v "$PWD/trabajo:/feria/trabajo" feria-local
```

Inside the container, run `sh preparar.sh` with the folder empty. If it works, continue with `cd trabajo` and `cat pedidos.txt`. Edit `trabajo/ficha.txt` from outside. Write down your prediction and run `sh ../check.sh` inside the container. Leave with `exit`. To resume the same round, repeat only the `docker run` command and go into `trabajo` without preparing again.

## Maintenance

From the lab folder, `sh probar.sh` uses a temporary folder and deletes it on exit. With the image already built, the same test runs with `docker run --rm --network none --user "$(id -u):$(id -g)" feria-local bash probar.sh`.
