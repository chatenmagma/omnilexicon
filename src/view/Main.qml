import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 1100
    height: 750

    title: "OmniLexicon"

    property bool mobile: width < 700

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        ToolBar {
            Layout.fillWidth: true

            RowLayout {
                anchors.fill: parent

                Label {
                    text: "OmniLexicon"
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                ToolButton {
                    text: "Paramètres"
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            Frame {
                visible: !mobile
                Layout.preferredWidth: 230
                Layout.fillHeight: true

                ColumnLayout {
                    anchors.fill: parent

                    Button { text: "Accueil" }
                    Button { text: "Documents" }
                    Button { text: "Lexique" }
                }
            }

            StackView {
                Layout.fillWidth: true
                Layout.fillHeight: true

                initialItem: Label {
                    text: "Bienvenue dans OmniLexicon"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
    }
}
