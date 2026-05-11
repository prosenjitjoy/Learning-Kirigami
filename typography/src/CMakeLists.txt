add_executable(typography)

ecm_add_qml_module(typography
    URI org.kde.tutorial
)

target_sources(typography PRIVATE
    main.cpp
)

ecm_target_qml_sources(typography
    SOURCES Main.qml
)

target_link_libraries(typography PRIVATE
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

install(TARGETS typography ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})

