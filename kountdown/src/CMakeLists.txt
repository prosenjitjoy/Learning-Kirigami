add_executable(kountdown)

ecm_add_qml_module(kountdown
    URI org.kde.tutorial
)

target_sources(kountdown PRIVATE
    main.cpp
)

ecm_target_qml_sources(kountdown
    SOURCES
    qml/Main.qml
    qml/AddDialog.qml
    qml/KountdownDelegate.qml
)

target_link_libraries(kountdown PRIVATE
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

install(TARGETS kountdown ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
