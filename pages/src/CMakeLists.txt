add_executable(pages)

ecm_add_qml_module(pages
    URI org.kde.tutorial
)

target_sources(pages PRIVATE
    main.cpp
)

ecm_target_qml_sources(pages SOURCES
    qml/Main.qml
    qml/BasicPage.qml
)

target_link_libraries(pages PRIVATE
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

install(TARGETS pages ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
