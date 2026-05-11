add_executable(controls)

ecm_add_qml_module(controls
    URI org.kde.tutorial
)

target_sources(controls PRIVATE
    main.cpp
)

ecm_target_qml_sources(controls SOURCES
    Main.qml
)

target_link_libraries(controls PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS controls ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
