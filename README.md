# micro_phoenix_live_view

**Phoenix LiveView, for AtomVM.** This repo is the LiveView half of an
AtomVM-flavored Phoenix stack — think of it as an *AtomVM edition fork* of
[phoenix_live_view](https://github.com/phoenixframework/phoenix_live_view).

It is **not a git fork**: no upstream source code is copied. It is a minimal
reimplementation (~1,800 lines) that deliberately keeps the upstream surface —
public module names, macros, `phx-*` markup, and the wire protocol — so LiveView
application code written for stock Phoenix compiles and runs on AtomVM unchanged.
The internals are our own and differ from upstream by design.

It is used together with [`micro_phoenix`](https://github.com/bright-org/micro_phoenix)
(the Phoenix subset: Endpoint/Router/Template/Socket) — see its README for the
full repository family.

## What lives here

The file layout mirrors upstream `lib/phoenix_live_view/`. Of the 18 public
modules, 13 carry exact upstream names; the remaining 5 are our internals
(`Assets`, `Compiler`, `ComponentPool`, `RenderedEngine`, `SessionStore`).

| File | Modules | Notes |
|---|---|---|
| `lib/phoenix_live_view.ex` | `Phoenix.LiveView` | `use Phoenix.LiveView` entry point |
| `lib/phoenix_live_view/socket.ex` | `Phoenix.LiveView.Socket` | assigns struct |
| `lib/phoenix_live_view/channel.ex` | `Phoenix.LiveView.Channel` | join/`event`/`live_patch`/`heartbeat` handling, diff replies |
| `lib/phoenix_live_view/plug.ex` | `Phoenix.LiveView.Plug` | first HTTP render of a live route |
| `lib/phoenix_live_view/router.ex` | `Phoenix.LiveView.Router` | `live/4`; `live_session/3` parses but is a no-op |
| `lib/phoenix_live_view/rendered.ex` | `Phoenix.LiveView.Rendered` | compiled template struct |
| `lib/phoenix_live_view/component.ex` | `Phoenix.Component` | `sigil_H`, `assign/3`, `assign_new/3`, `render_slot`, `used_input?/1`; `attr`/`slot` parse but are not enforced |
| `lib/phoenix_live_view/live_component.ex` | `Phoenix.LiveComponent`, `Phoenix.LiveView.Component`, `Phoenix.LiveComponent.CID` | stateful components incl. nesting |
| `lib/phoenix_live_view/js.ex` | `Phoenix.LiveView.JS` | command struct for `phx-*` bindings |
| `lib/phoenix_live_view/live_stream.ex` | `Phoenix.LiveView.LiveStream` | struct placeholder — streams not implemented yet |
| `lib/phoenix_live_view/assets.ex` + `assets/lv.js` | `Phoenix.LiveView.Assets` | the client JS, compiled into this library and served at `/assets/lv.js` — no npm/node toolchain needed |
| `component_pool.ex`, `compiler.ex`, `rendered_engine.ex`, `session_store.ex` | *(ours)* | component ids, HEEx compile hook, diff engine, session storage |
| `lib/mix/tasks/compile.phoenix_live_view.ex` | `Mix.Tasks.Compile.PhoenixLiveView` | same name as the upstream Mix task |

## What works (all covered by the test suite)

- First render over plain HTTP via `Phoenix.LiveView.Plug`, inside the app's
  layouts.
- WebSocket join on `lv:` topics, then `event` handling and **diff-only** patch
  delivery (statics shared per session, keyed list diffs, element-level diffs).
- `LiveComponent`s — including nested components addressed by CID.
- Navigation between LiveViews through `patch` links (client sends a
  `live_patch` event; the server re-renders and replies).
- Forms: `phx-change` / `phx-submit` with `Phoenix.HTML.FormData` and input
  value preservation.
- A self-contained client (`lv.js`): LiveSocket-style connect, reconnect,
  event sending — served from `/assets/lv.js`.

## What is not implemented (yet)

- Server-initiated pushes: `push_patch/2`, `push_navigate/2`, `push_event/3`,
  and `send_update/3` (LiveComponent re-renders are client-driven only).
- Streams (`stream_configure` / `stream_insert`).
- Cross-session fingerprint/statics caching.
- JS command coverage beyond what the sample apps use.

## Usage

Add it the way the sample app does — one dependency line, resolved to a local
checkout via an env var or to the GitHub fork:

```elixir
fork_dep(:micro_phoenix_live_view, "MICRO_PHOENIX_LV_PATH",
         "bright-org/micro_phoenix_live_view", "main")
```

Then in your app: `live "/posts", PostLive` in the router, `use Phoenix.LiveView`
in the module, and include `/assets/lv.js` from your page layout (the sample
mounts it exactly like stock Phoenix mounts `phoenix_live_view.js`).

## Compatibility evidence

- The sample app's LiveView code (e.g. its `PostLive`, ~100 lines) uses **no
  API outside upstream phoenix_live_view**. The same `lib/` + `config/`, with
  only the dependency lines swapped to real hex packages, compiles against
  `phoenix_live_view 1.0.9` and runs there in a browser: voting, parent and
  nested components, and create-through-form all verified end to end.
- Conversely, the code in this repo's test suite runs against our server over
  the same wire format.

Scope of the claim: the app-facing surface (names, APIs, markup, wire). The
internals are ours.

## Tests

```bash
mix test          # 32 tests, 0 failures (v0.1.0)
```

`test/atomvm/` holds probe modules used when the same flows are exercised on a
real AtomVM build (driven from the sample app's `mix phoenix.atomvm.run`).
