add_executable(forms)

ecm_add_qml_module(forms
    URI org.kde.tutorial
)

target_sources(forms PRIVATE
    main.cpp
)

ecm_target_qml_sources(forms SOURCES
    Main.qml
)

target_link_libraries(forms PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS forms ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
