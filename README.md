# temporal(io) playground

This is a playground to work with [temporal](https://github.com/temporalio/temporal)

The setup is based on container images / docker compose.

See https://docs.temporal.io for more inside.

## dependencies

* `docker` / `docker compose` OR any equally capable container runtime, like `podman` with `compose` support

## setup

### start

```shell
make up
```

### stop

```shell
make down
```

### note
> all `make` commands are just a proxy for `scripts/local/tools.sh`

## run examples

### php

```shell
docker compose exec app php app.php simple-activity
```

## inspect

For the temporal-ui visit `localhost:8080` after `make up` and executing an example.

## history
- originally based on
    * https://github.com/temporalio/samples-php
    * permalink: https://github.com/temporalio/samples-php/tree/e97f2ae559e554aad0a82272310bada2c92a588d
- used a deprecated setup with `docker.io/temporalio/auto-setup` container image
- upgraded to `docker.io/temporalio/server`
- adapted postgres setup + temporal namespace setup, all based on:
    * permalink: https://github.com/temporalio/samples-server/blob/b7bc4c54f6eddfaf03d6b0a3c52e206512814f4f/compose/docker-compose-postgres.yml
