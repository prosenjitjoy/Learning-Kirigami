add_executable(cards)

ecm_add_qml_module(cards
    URI org.kde.tutorial
    RESOURCES
        banner.png
)

target_sources(cards PRIVATE
    main.cpp
)

ecm_target_qml_sources(cards SOURCES
    Main.qml
)

target_link_libraries(cards PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::CoreAddons
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS cards ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
