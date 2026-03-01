pragma Singleton

import QtCore

import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs

import org.kde.kirigami as Kirigami

Kirigami.ApplicationWindow {
    width: 640
    height: 480
    visible: true
    title: "Docrush"

    Kirigami.Page {
        anchors.fill: parent

            Button {
                anchors.centerIn: parent
                text: "Choose File"
                onClicked: fileDialog.open()
            }
    }

    FileDialog {
        id: fileDialog
        currentFolder: StandardPaths.standardLocations(StandardPaths.DocumentsLocation)[0]
        nameFilters: ["PDF Files (*.pdf)"]
    }
}
