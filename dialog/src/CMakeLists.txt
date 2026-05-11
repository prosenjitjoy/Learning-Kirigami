add_executable(dialog)

ecm_add_qml_module(dialog
    URI org.kde.tutorial
)

target_sources(dialog PRIVATE
    main.cpp
)

ecm_target_qml_sources(dialog SOURCES
    Main.qml
)

target_link_libraries(dialog PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS dialog ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
