add_executable(connectcpp)

ecm_add_qml_module(connectcpp
    URI org.kde.tutorial
)

target_sources(connectcpp PRIVATE
    main.cpp
)

ecm_target_qml_sources(connectcpp SOURCES
    Main.qml
)

target_link_libraries(connectcpp PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::CoreAddons
    KF6::IconThemes
    kirigami-hello-components
)

add_subdirectory(components)

install(TARGETS connectcpp ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})


