import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import PageEnum 1.0
import Style 1.0

import "../Controls2"

ListViewType {
    id: root

    property string searchQuery: ""

    signal serverSettingsOpened()

    leftMargin: 16
    rightMargin: 16
    bottomMargin: 16 + PageController.safeAreaBottomMargin

    model: ServersModel

    delegate: ServerListItem {
        id: serverItem

        readonly property bool isMatch: {
            var q = root.searchQuery.trim().toLowerCase()
            if (q.length === 0) return true

            var sName = (typeof model !== "undefined" && model.name !== undefined && model.name !== null)
                ? String(model.name).toLowerCase() : ""
            var sHost = (typeof model !== "undefined" && model.hostName !== undefined && model.hostName !== null)
                ? String(model.hostName).toLowerCase() : ""
            var sIp   = (typeof model !== "undefined" && model.serverIp !== undefined && model.serverIp !== null)
                ? String(model.serverIp).toLowerCase() : ""

            return sName.indexOf(q) !== -1 || sHost.indexOf(q) !== -1 || sIp.indexOf(q) !== -1
        }

        width: root.width - root.leftMargin - root.rightMargin
        visible: isMatch
        height: isMatch ? implicitHeight : 0

        onServerSettingsClicked: {
            root.serverSettingsOpened()
        }
    }
}
