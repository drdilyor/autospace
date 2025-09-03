# Make sure it produce autospace.so instead of libautospace.so
add_library(autospace SHARED autospace.cpp)
target_link_libraries(autospace PRIVATE Fcitx5::Core)
set_target_properties(autospace PROPERTIES PREFIX "")
install(TARGETS autospace DESTINATION "${FCITX_INSTALL_LIBDIR}/fcitx5")

# Addon config file
# We need additional layer of conversion because we want PROJECT_VERSION in it.
set(PROJECT_VERSION "0.1.0")
configure_file(autospace-addon.conf.in autospace-addon.conf)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/autospace-addon.conf" RENAME autospace.conf DESTINATION "${FCITX_INSTALL_PKGDATADIR}/addon")

# Input Method registration file
install(FILES "autospace.conf" DESTINATION "${FCITX_INSTALL_PKGDATADIR}/inputmethod")
