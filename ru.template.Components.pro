TARGET = ru.template.Components

CONFIG += \
    auroraapp

PKGCONFIG += \

SOURCES += \
    src/main.cpp \

HEADERS += \

DISTFILES += \
    qml/pages/PracticeOnePage.qml \
    qml/pages/PracticeThreePage.qml \
    qml/pages/PracticeTwoPage.qml \
    rpm/ru.template.Components.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/ru.template.Components.ts \
    translations/ru.template.Components-ru.ts \
