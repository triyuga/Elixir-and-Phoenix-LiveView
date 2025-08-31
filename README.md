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

## Clean-up git and commit

Remove default .git files:
`rm -rf hello_live/.git`
`rm -f .git/index.lock` ?
Commit.

## Explore

http://localhost:4000

### LiveDashboard & Mail
http://localhost:4000/dev/mailbox
http://localhost:4000/dev/dashboard

### See all routes:
`mix phx.routes`


## Realtime CRUD + Validations (generator)

```sh
mix phx.gen.live Catalog Product products name:string price:decimal in_stock:boolean
mix ecto.migrate
mix phx.server
```

Add product routes to `hello_live/lib/hello_live_web/router.ex`