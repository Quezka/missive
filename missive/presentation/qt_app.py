"""Starts the Qt event loop around an already-wired set of services."""
from __future__ import annotations

from PySide6.QtWidgets import QApplication
from quezka_ui.app import create_application as _create

from .. import APP_ID, APP_NAME
from .icons import APP_ICON  # noqa: F401  (the shared module; configured by create_application)

ICON = __import__("pathlib").Path(__file__).resolve().parent.parent / "assets" / "icon.svg"


def create_application(argv: list[str]) -> QApplication:
    return _create(argv, name=APP_NAME, app_id=APP_ID, icon=ICON, locale_package="missive.presentation.locales")


def run(services, argv: list[str], updates=None) -> int:
    from .main_window import MainWindow

    app = create_application(argv)
    from pathlib import Path as _Path
    from quezka_ui import splash as _splash
    from .. import __version__
    from .i18n import _ as _tr
    # start-up screen (kit): app colour, icon, what it's doing; gone once the window is up
    splash = _splash.Splash("Missive", _tr("A calm, private mail client"), __version__,
                            _Path(__file__).resolve().parents[1] / "assets" / "icon.svg", "#B45309") \
        if _splash.wanted(argv) else None
    if splash is not None:
        splash.show()
        splash.step(splash.text("Building the interface…"), 0.6)
    window = MainWindow(services, auto_sync=True, updates=updates)  # looks for new mail when it opens, then every few minutes
    window.show()
    if splash is not None:
        splash.finish()
    return app.exec()
