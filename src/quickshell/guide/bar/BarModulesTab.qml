import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../../"
import "modules"

BarModulesSettings {
    id: barModulesRoot
    subTabIndex: 1
    deferredStages: 17

    function inView(item) {
        if (!item || !visible) return false;
        void modulesFlick.contentY;
        void modulesFlick.contentHeight;
        void modulesFlick.height;
        void item.y;
        void item.height;
        const top = item.mapToItem(modulesFlick.contentItem, 0, 0).y;
        const margin = modulesFlick.height * 0.5;
        return top + item.height > modulesFlick.contentY - margin && top < modulesFlick.contentY + modulesFlick.height + margin;
    }

    Flickable {
        id: modulesFlick
        anchors.fill: parent
        anchors.topMargin: rootObj.s(8)
        anchors.leftMargin: rootObj.s(8)
        anchors.rightMargin: rootObj.s(8)
        anchors.bottomMargin: rootObj.s(4)
        contentHeight: modulesCol.implicitHeight + rootObj.s(16)
        contentWidth: width
        clip: true
        boundsBehavior: Flickable.StopAtBounds

        ScrollBar.vertical: ScrollBar {
            active: parent.moving || parent.movingVertically
            width: rootObj.s(4)
            policy: ScrollBar.AsNeeded
            contentItem: Rectangle {
                implicitWidth: rootObj.s(4)
                radius: rootObj.s(2)
                color: ThemeBackend.surface2
            }
        }

        ColumnLayout {
            id: modulesCol
            width: parent.width - (parent.contentHeight > parent.height ? rootObj.s(6) : 0)
            spacing: rootObj.s(12)

            BarMenuCard { tab: barModulesRoot }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 1
                sourceComponent: BarWorkspacesCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 2
                sourceComponent: BarTimeDateCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 3
                sourceComponent: BarVisualizerCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 4
                sourceComponent: BarSysmonCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 5
                sourceComponent: BarBatteryCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 6
                sourceComponent: BarNetworkCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 7
                sourceComponent: BarLidCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 8
                sourceComponent: BarPhoneCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 9
                sourceComponent: BarGatusCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 10
                sourceComponent: BarColorpickCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 11
                sourceComponent: BarPrivacyCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 12
                sourceComponent: BarBtbatCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 13
                sourceComponent: BarVpnCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 14
                sourceComponent: BarBluetoothCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 15
                sourceComponent: BarVolumeCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 16
                sourceComponent: BarKeyboardCard { tab: barModulesRoot }
            }

            Loader {
                Layout.fillWidth: true
                active: barModulesRoot.deferredStage >= 17
                sourceComponent: BarMediaCard { tab: barModulesRoot }
            }
        }
    }
}
