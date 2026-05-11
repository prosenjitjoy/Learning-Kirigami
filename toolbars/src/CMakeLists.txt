add_executable(toolbars)

ecm_add_qml_module(toolbars
    URI org.kde.tutorial
)

target_sources(toolbars PRIVATE
    main.cpp
)

ecm_target_qml_sources(toolbars SOURCES
    Main.qml
)

target_link_libraries(toolbars PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS toolbars ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
