# hello_live

## Init

Created with the help of ChatGPT-5:
https://chatgpt.com/c/68b27dda-8a20-832d-b0d8-97b37fe57a59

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

http://localhost:4000/products

  GET   /products                              HelloLiveWeb.ProductLive.Index :index
  GET   /products/new                          HelloLiveWeb.ProductLive.Form :new
  GET   /products/:id/edit                     HelloLiveWeb.ProductLive.Form :edit
  GET   /products/:id                          HelloLiveWeb.ProductLive.Show :show
  GET   /products/:id/show/edit

## Next...

0) Test live updates - didn't seem to be working...
1) Convert `/products/new` response to a modal
2) Live Search (debounced, no page reloads)
3) Streaming list (constant-time updates for big feeds)
4) Presence (who’s online) with PubSub
5) File uploads (no JS framework)
6) Tiny JS interop (hooks) — optional

- Add live navigation: use live_patch/1 to keep state while switching views.
- Try temporary assigns for massive lists: @socket = assign(socket, :items, [], temporary_assigns: [items: []]).
- Add rate limiting on events with phx-debounce, phx-throttle.
- Explore components (.button, .table) and function components for reusable UI.

Deployment!