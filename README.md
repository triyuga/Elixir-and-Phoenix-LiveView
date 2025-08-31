# hello_live

## Init

Created with:
`mix phx.new hello_live --live`

May need to install some libs:
`brew update`
`brew install erlang elixir`

## Database

Database with docker:
* Add [docker-compose.yml](./docker-compose.yml)
* `docker compose up -d`
* `docker compose ps`

## Run

`mix phx.server`