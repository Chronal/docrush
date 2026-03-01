#! /usr/bin/env python

import sys
from pathlib import Path

from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication

QML_MODULES_PATH = Path(__file__).parent / 'qml'

if __name__ == "__main__":
    app = QApplication(sys.argv)
    engine = QQmlApplicationEngine()

    engine.addImportPath(QML_MODULES_PATH)
    engine.loadFromModule("Core", "Main")

    if not engine.rootObjects():
        sys.exit(1)

    sys.exit(app.exec())
