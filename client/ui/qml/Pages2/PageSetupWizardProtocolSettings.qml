import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import PageEnum 1.0
import ContainerProps 1.0
import Style 1.0

import "./"
import "../Controls2"
import "../Controls2/TextTypes"

PageType {
    id: root

    property string selectedAwgVersion: "3.0"

    function startSelectedAwgInstall() {
        var containerName = (root.selectedAwgVersion === "3.0")
            ? "amnezia-awg3"
            : "amnezia-awg"

        var container = ContainerProps.containerFromString(containerName)
        InstallController.setShouldCreateServer(true)
        InstallController.install(container)
        PageController.goToPage(PageEnum.PageSetupWizardInstalling)
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.topMargin: PageController.safeAreaTopMargin
        anchors.bottomMargin: 16 + PageController.safeAreaBottomMargin
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 14

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 48

            IconButtonType {
                x: -12
                y: 0
                icon.source: "qrc:/images/controls/arrow-left.svg"
                Accessible.name: qsTr("Back")
                onClicked: PageController.goBack()
            }
        }

        SectionHeaderType {
            Layout.fillWidth: true
            headerText: qsTr("Выберите протокол")
            descriptionText: qsTr("Выберите версию AmneziaWG для установки на сервер")
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Rectangle {
                Layout.fillWidth: true
                height: 92
                radius: 12
                color: root.selectedAwgVersion === "2.0"
                    ? AmneziaStyle.color.charcoalGrey
                    : AmneziaStyle.color.translucentWhite
                border.width: root.selectedAwgVersion === "2.0" ? 2 : 1
                border.color: root.selectedAwgVersion === "2.0"
                    ? AmneziaStyle.color.vibrantPurple
                    : AmneziaStyle.color.borderSoft

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 4

                    Label {
                        text: "AmneziaWG 2.0"
                        color: AmneziaStyle.color.paleGray
                        font.pixelSize: 15
                        font.bold: true
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Классическая обфускация")
                        color: AmneziaStyle.color.mutedGray
                        font.pixelSize: 12
                        wrapMode: Text.WordWrap
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.selectedAwgVersion = "2.0"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 92
                radius: 12
                color: root.selectedAwgVersion === "3.0"
                    ? AmneziaStyle.color.charcoalGrey
                    : AmneziaStyle.color.translucentWhite
                border.width: root.selectedAwgVersion === "3.0" ? 2 : 1
                border.color: root.selectedAwgVersion === "3.0"
                    ? AmneziaStyle.color.vibrantPurple
                    : AmneziaStyle.color.borderSoft

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 4

                    Label {
                        text: "AmneziaWG 3.0"
                        color: AmneziaStyle.color.paleGray
                        font.pixelSize: 15
                        font.bold: true
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Усиленный DPI-обход")
                        color: AmneziaStyle.color.mutedGray
                        font.pixelSize: 12
                        wrapMode: Text.WordWrap
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.selectedAwgVersion = "3.0"
                }
            }
        }

        BasicButtonType {
            Layout.fillWidth: true
            Layout.topMargin: 8
            text: qsTr("Установить AmneziaWG ") + root.selectedAwgVersion
            onClicked: root.startSelectedAwgInstall()
        }

        Item {
            Layout.fillHeight: true
        }
    }
}
