# Missive

A calm, fast, private mail client in the style of the Quire suite (Quire, Ligature, Gantry…).

Since 0.17 the app is written in Rust in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/missive`); this
repository holds its packaging and releases, and the Python version (frozen at 0.16) in `missive/`.

**Status: 0.5.** It reads mail from IMAP accounts (without changing anything on the server) and from a built-in
demo mailbox, and it can write: new message, reply, reply to all, forward, with a few seconds to undo after Send.
It does not delete, move or mark mail on a server.

## Run from source

Missive is written in Rust. The code lives in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/missive`), with the
rest of the suite; this repository holds the release builds, which CI makes from the suite-rs commit in
`suite-rs.ref`, and the frozen Python version in `missive/`, kept only as the reference for file compatibility.

```sh
git clone https://github.com/Quezka/suite-rs && cd suite-rs
cargo run --release -p missive -- --demo
cargo test -p missive
```

Releases (Linux `.deb`, Windows setup) are on the [releases page](https://github.com/Quezka/missive/releases), or
install and update Missive with Quay.


## What it does now

- Three panes: folders (with a unified "All inboxes"), conversations, and the message.
- Conversations are threaded by `In-Reply-To` / `References`, falling back to the subject.
- Fast offline search over everything fetched (SQLite FTS5: subjects, senders, bodies, prefixes).
- HTML mail is cleaned before it is shown: no scripts, forms or styles; **remote pictures are not loaded**
  (they are how senders know you opened a message) until you press "Load pictures"; every link is shown
  with its real address and asks before it opens.
- The IMAP adapter only uses `EXAMINE` and `BODY.PEEK`, so looking at mail never marks it read.
- Writing: new message, reply, reply to all and forward; Send waits eight seconds (with Undo) and then goes out over SMTP with TLS, signed in with your password or your Google/Microsoft token. Nothing is typed or sent behind your back.
- Checks for new mail in the background (on opening and every five minutes) and keeps the newest letters ready, so the window never waits for the server.
- Russian and Italian translations, like the rest of the suite.

## Accounts

Add an account from the app: an address and a password, or **Sign in with Google / Microsoft** in your browser
(OAuth, no password; see [docs/OAUTH.md](docs/OAUTH.md) for the one-time client ID setup). Passwords and sign-in
tokens live in the system keyring.

## Not yet (see CHANGELOG for the plan)

Attachments (you can read mail that has them, not send them yet), drafts, snooze,
rules, keyboard shortcuts, suite integration (mail → Quire task, invite →
Quire event, "Edit in Ligature"), packaging (.deb, Windows installer), an Android app.

## Architecture

Same Clean Architecture as Quire: `domain` (pure mail rules) → `application` (use cases, ports, records) →
`infrastructure` (SQLite store, IMAP source, demo source, keyring) and `presentation` (Qt), wired in
`bootstrap.py`. `tests/test_architecture.py` enforces the import rules.

Passwords live in the operating system's keyring, never in the database.

## Licence

GPL-3.0-or-later.
