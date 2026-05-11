add_executable(chips)

ecm_add_qml_module(chips
    URI org.kde.tutorial
)

target_sources(chips PRIVATE
    main.cpp
)

ecm_target_qml_sources(chips SOURCES
    Main.qml
)

target_link_libraries(chips PRIVATE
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

install(TARGETS chips ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
