# micro_phoenix_live_view

A minimal Phoenix LiveView implementation that runs on
[AtomVM](https://github.com/atomvm/AtomVM) — think of it as the **AtomVM
edition of [phoenix_live_view](https://github.com/phoenixframework/phoenix_live_view)**:
LiveView application code written for stock Phoenix runs on AtomVM without
changes.

It is not a git fork — no upstream code is copied. Module names, the file
layout under `lib/phoenix_live_view/` and the wire protocol follow upstream,
and the internals are a minimal reimplementation for AtomVM.

Used together with [`micro_phoenix`](https://github.com/bright-org/micro_phoenix).
See `phoenix_micro_example` for the sample app and setup.
