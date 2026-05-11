add_executable(listviews)

ecm_add_qml_module(listviews
    URI org.kde.tutorial
)

target_sources(listviews PRIVATE
    main.cpp
)

ecm_target_qml_sources(listviews SOURCES
    Main.qml
)

target_link_libraries(listviews PRIVATE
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

install(TARGETS listviews ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})