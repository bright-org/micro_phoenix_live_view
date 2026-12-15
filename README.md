# micro_phoenix_live_view

A minimal Elixir implementation of Phoenix LiveView that runs on
[AtomVM](https://github.com/atomvm/AtomVM).

It is not a fork — no upstream code is copied. Module names, the
`lib/phoenix_live_view/` layout and the wire protocol follow upstream
[`phoenix_live_view`](https://github.com/phoenixframework/phoenix_live_view),
and the internals are a minimal reimplementation for AtomVM.

Used together with [`micro_phoenix`](https://github.com/bright-org/micro_phoenix).
See `test/atomvm/` in this repo for minimal usage examples.
