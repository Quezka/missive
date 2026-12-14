# Changelog

## [0.18.0] - 2026-12-14

- **A fresh look for every screen.** Bigger text and bigger buttons and click targets, easier to read and to hit.
- Empty lists and pages now say what goes there and how to add the first item, instead of showing a blank space.
- Dialog buttons always stay visible, even when the dialog is taller than the window.
- Every screen fits small laptop screens (1366x768) and narrow windows.
- Search and password fields match the other Quezka apps, read and flagged marks in the message list are fixed, and settings cards stand out.

## [0.17.2] - 2026-12-10

- Settings fit narrow windows: the settings column no longer grows wider than the window.

## [0.17.1] - 2026-12-09

- **One look everywhere:** buttons, dropdowns, list rows and toolbar buttons now look and respond the same in every suite app: a soft highlight under the pointer, a press effect, and a clear ring around whatever has the keyboard focus. Dropdowns open the suite's own menu instead of the plain one.

## [0.17.0] - 2026-12-04

- **Missive is now written in Rust.** Your accounts, mail and passwords carry over: it opens the same mail database and reads the passwords Missive saved in your system keyring.
- Same safety rules: reading never marks, moves or deletes mail; remote pictures stay blocked until you load them, and only from the public internet.
- Reading, search, replies, forwarding, undo-send, Google and Microsoft sign-in are all there.
- Updates now come through Quay.

## [0.16.1] - 2026-11-30

- **Start-up screen:** a card in the app's colour with its icon, version and progress shows while it opens, like Quire's. (Suite kit 0.17.0.)

## [0.16.0] - 2026-11-30

- **Wider sidebar:** the folder list can now be dragged up to 480 px wide. (Suite kit 0.16.0.)

## [0.15.1] - 2026-11-16

- **Lists and menus open right under their box** when you chose an interface size other than 100% on GNOME (kit 0.15.1).

## [0.15.0] - 2026-11-16

- **Fits split screen:** the window can shrink to half of a 1366×768 screen; pages that need more room scroll sideways instead of pushing the window wider, and the start tiles wrap (kit 0.15.0).
- **Trackpad glide:** a two-finger flick keeps scrolling after your fingers lift, on GNOME too.
- **Roomier text on small screens:** spacing around text no longer shrinks.

## [0.14.2] - 2026-11-16

- **Fits small screens better:** on a small screen or a small window (like a 1366×768 laptop) text and spacing get a little tighter instead of being cut or squeezed, and follow as you resize the window (kit 0.14.0).

## [0.14.1] - 2026-11-15

- **New icon**, drawn like every other Quezka app: the same rounded square in its own plain colour with a white symbol.
- Navigation rail on short screens (a 1366×768 laptop): when the page names under the icons would squeeze together, they move beside the icons (kit 0.13.1).

## [0.14.0] - 2026-11-14

The suite's new look: **Material 3, tonal** (no more liquid glass).

- A **navigation rail**: each page an icon with its name under it; icons only in a narrow window.
- Soft tonal background, white cards with big round corners, filled text boxes, darker text, one filled button for the main action.
- Menus, lists and tooltips are solid; the "Glass look" and "See-through windows" settings are gone, and the app leaves GNOME Blur my Shell's list (smoother scrolling).

## [0.13.2] - 2026-11-14

- **Menus open where you click, at any interface size** (they used to drift up and left above 100 %, on Wayland).

## [0.13.1] - 2026-11-09

- Smoother scrolling and window moves: the app only asks GNOME's Blur my Shell to blur behind its windows while they're see-through (with see-through off, that blur was redone on every frame for nothing). The glass header over scrolling pages is cheaper to draw.

## [0.13.0] - 2026-11-09

The suite's new shared look (one design system for every app, `suite-rs/design/tokens.json`):

- **Neutral greys** instead of blue-tinted backgrounds, sidebars and borders; indigo stays as the one accent colour.
- **Bigger, clearer text** on one type scale shared with the phone apps: body text 16 px, nothing smaller than 13 px;
  titles and buttons follow the same sizes everywhere (the Interface size setting still scales it all).
- The same corner radii and spacing in every app.

## [0.12.0] - 2026-11-09

Real transparency and corners that line up (suite-kit 0.10).

- **See-through windows**: where the desktop can blur what's behind a window, the main window and dialogs let it show
  through, like Windows Aero or macOS sidebars; cards stay solid. On Windows it's the system's Acrylic. On GNOME it
  needs the Blur my Shell extension (the app adds itself to its list). Switch it in Settings, Look.
- **Corners line up**: the sidebar, cards and the Settings list share one radius and one gap, and what's inside them is
  rounded to match, so the curves run side by side. The Settings header floats over the cards, as wide as them.
- The glass look's description in Settings says what it really does now.

## [0.11.0] - 2026-11-08

### Changed
- **Liquid glass done properly, the Apple way.** Backgrounds are plain again and content stays solid; the chrome is glass. Menus, drop-down lists and tooltips blur what's really under them, settings headers float over their cards and blur them as they scroll, and the sidebar floats as an inset panel. On Windows 11 the window shows the system's Mica behind the sidebar. The colour wash is gone.

## [0.10.0] - 2026-11-08

### Changed
- **A glass look on top of Material 3, with brighter colours:** frosted, see-through surfaces over a soft wash of colour. Settings turns it off; High contrast stays solid.
- **Settings is redone in the suite's new window:** sections on the left, cards of rows with switches, nothing cut off on a small screen. Every other window gets its title on top and a filled Save button.

## [0.9.0] - 2026-11-04

### Changed
- The icons are Material Symbols now: outlined, and filled for what is selected.

## [0.8.0] - 2026-11-04

### Changed
- A new look: Material 3 shapes and tonal colours, and the Manrope typeface. A flick on a trackpad now keeps gliding; a mouse wheel works as before.

## [0.7.2] - 2026-11-04

Fixed: changing the interface size and pressing Restart now works, and a button's menu opens exactly under the button (kit 0.5.3).

## [0.7.1] - 2026-11-04

(0.7.0 was tagged by mistake with the wrong version number and never released.)

### Changed
- **HTML mail looks as it was designed**: colours, tables, widths, alignment and fonts are kept (still with no scripts, no forms and nothing loaded from the internet by itself). Text the sender hid, like a newsletter's preview line, stays hidden. A designed letter is shown on white paper, also in the dark theme, and a layout wider than the reader fits the room instead of scrolling sideways.
- **Much more responsive**: a big letter no longer freezes the window while it is prepared (over 2 seconds before, a few milliseconds now), one you have just read opens at once, the letters next to the open one are downloaded ahead, and each click saves a round trip to the server.

## [0.6.0] - 2026-11-03

### Added
- **Settings tab** (the gear, or Ctrl+,): accounts (add, remove), how often to check for new mail (2 to 30 minutes, or
  only on refresh), appearance and high contrast, language, interface size, updates.
- **Updates from inside the app**: Missive checks GitHub once a day and installs the new .deb or setup itself.
- **Several messages at once**: Ctrl/Shift+click, Ctrl+A or the select-all button, then mark as read, mark as
  unread or delete (to the server's Trash). "Select all N here" reaches past what the list shows. Right-click and
  the Delete key work too. These are the only changes Missive makes on the server, and only when you ask.

## [0.5.1] - 2026-10-27

Fixed: a letter you open is marked read in the list at once (the dot and the bold go away, the unread counts drop, the list doesn't jump), even while its text is still loading.

Fixed: pictures in mail did not show. Qt only draws pictures from files, so pictures on the internet never appeared even after Load pictures, and pictures sent inside the message (`cid:`) were never put back. Now pictures inside a message show at once (nothing is fetched, so nothing can track you; if they sit past the first 250 KB the message is fetched again in full), and Load pictures really fetches the internet ones, scaled to the window. Fetching has hard rules: only public addresses (a message can't make your computer contact your router, your NAS or localhost), no cookies, no cache, no referrer, 15 s and 8 MB per picture, at most 40 per message, and an old request is dropped the moment you open another letter.

## [0.5.0] - 2026-10-27

Writing mail: **New message**, **Reply**, **Reply to all** and **Forward**, in a compose window that stays out of the way while you read. Send waits eight seconds with an **Undo** bar (and still sends if you close the window), then goes out over SMTP with TLS, signed in with your password or with your Google or Microsoft token (Google needs nothing new; a Microsoft account must be removed and added again once to grant the send permission). A message the server refuses comes back for you to fix, with everything you typed. Replies quote the original and keep the thread; Bcc stays out of the headers; a mistyped address is named before anything is sent. Accounts without Gmail's or Outlook's habit of filing sent mail get a copy in their Sent folder. Outgoing server settings per account (guessed for common providers). Includes everything in 0.4.2 below, which was never released on its own.

## [0.4.2] - 2026-10-27

Faster and clearer. A folder with nothing new is now skipped after one tiny question to the server instead of being opened, so checking a big Gmail takes seconds. Fetching letters ahead of time uses its own connection and the check no longer shows as busy while it does, so a letter you click never waits behind it. Only the first 250 KB of a message is downloaded. Folder names written in other alphabets (a Russian Gmail's "Спам", "Корзина", "Вся почта") are now shown properly instead of as codes. `missive --debug` (or MISSIVE_DEBUG=1) prints how long each server step takes, to find slow spots.

## [0.4.1] - 2026-10-27

(The 0.4.0 tag never produced a release: its version number had not been bumped. This is the same work, released as 0.4.1.)

Fixed: Missive no longer freezes after signing in. Checking for new mail now runs in the background (the window stays usable, with a progress bar and a status line), a mailbox's first check takes only the newest 300 messages of each folder instead of every message (a Gmail "All Mail" has tens of thousands), and one folder that can't be read no longer stops the others. Mail is checked when the app opens and every five minutes.

Faster: opening a letter used to sign in again and download the whole message with its attachments. Missive now keeps its connection open, downloads only the start of each message (the text), fetches in the background with a "Loading…" state, and pre-downloads the newest inbox mail after each check so it opens instantly.

New look: a sidebar with folder icons and unread counts, conversations with round avatars under Today / Yesterday / Last 7 days headings, a reader with the sender's avatar, name, address and date, a banner for blocked pictures, empty states, and a settings menu (appearance, high contrast, remove account). Light, dark and high contrast. Ctrl+R / F5 check for mail, Ctrl+F searches.

## [0.3.0] - 2026-10-27

Sign in with Google or Microsoft in your browser, no password (OAuth 2.0 with PKCE, then IMAP XOAUTH2): Gmail and Google Workspace, Outlook.com, Hotmail and Microsoft 365. Missive keeps only a refresh token in the system keyring. The Add account screen has a "Sign in with" choice that follows the address (Outlook and Hotmail now work; a school on Google can be picked by hand). The client IDs are yours, made once for free: see docs/OAUTH.md. Gmail still works with an app password. Existing accounts keep working (the database gains an `auth` column by itself). Still read-only.

## [0.2.1] - 2026-10-27

Fixed: the compact text size now reaches labels, buttons, menus and lists too (the desktop theme was keeping them at the system's larger size), so the whole interface really is smaller.

## [0.2.0] - 2026-10-27

Account setup: a welcome page and an Add account screen (address, password; the server is guessed for common providers and can be corrected). The sign-in is checked before anything is saved, the password goes to the system keyring, and an account can be removed again (its stored mail and password are forgotten; nothing changes on the server). Compact interface from the shared toolkit 0.5.0.

## [0.1.0] - 2026-10-26

First slice, read-only: folders, threaded conversations, full-text search, cleaned HTML with remote pictures
blocked, an IMAP adapter that only looks (EXAMINE / BODY.PEEK), a demo mailbox, Russian and Italian.

Packaging: a .deb and a Windows setup are built by CI and published with each release (Quay installs them). Account
setup in the UI, composing and sending are still to come.
