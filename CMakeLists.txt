# ----------------------------------------------------------------------------
#   CMake build for V32BASIC, the QBasic-style BASIC to C translator for v32cc
#
#   Laid out after the CMake builds of the other v32 tools (v32lua, v32as,
#   MEDIAtoVIRCON). It is an ALTERNATIVE to the base Makefile, which keeps
#   working as before (`make`, `make check`, `make sysinstall`, ...); the two
#   never share build products. Build out of tree, and NOT in ./build (the
#   Makefile's objects are there and its `make clean` removes it).
#
#       cmake -S . -B build-cmake   (MSYS2/MinGW: add -G "MSYS Makefiles")
#       cmake --build build-cmake
#       ctest --test-dir build-cmake        (see the tests below)
#       cmake --install build-cmake         (may need sudo / an elevated shell)
#       cmake --build build-cmake --target uninstall
#       cpack --config build-cmake/CPackConfig.cmake
#                                           (.tar.gz and .deb, or .zip on Windows)
#
#   Default install locations (as for `make sysinstall`):
#
#       Linux / macOS: /usr/local/bin/V32BASIC
#                      /usr/local/Vircon32/v32tools/include/V32BASIC/  basrt.h, basrt.c (the run time)
#                      /usr/local/Vircon32/v32tools/docs/V32BASIC/     README.md, CHANGELOG.md, LICENSE, docs/USAGE.md
#                      /usr/local/share/man/man1/V32BASIC.1
#                      the Spanish and French documents beside the English ones (README.es.md,
#                      docs/USAGE.fr.md ...) and the pages in share/man/es/man1, share/man/fr/man1
#       Windows      : <Program Files>/Vircon32/v32tools/V32BASIC.exe
#                      <Program Files>/Vircon32/v32tools/include/V32BASIC/
#                      <Program Files>/Vircon32/v32tools/docs/V32BASIC/  (documents, man/man1/V32BASIC.1)
#
#   Change the root with -DCMAKE_INSTALL_PREFIX=<dir> (or `cmake --install
#   ... --prefix <dir>`; DESTDIR works). V32BASIC finds its run time beside
#   itself in either layout (include/V32BASIC, ../Vircon32/v32tools/include/
#   V32BASIC), so a moved tree keeps working; the configured folder is also
#   compiled in (V32BASIC_LIBDIR) as the last place to look.
#
#   Tests: `version`, `translate` (a sample to C) and `mancheck` (English,
#   Spanish, French) always, `checki18n` when python3 is found; the
#   full suite (tests/run.sh: every test and sample compiled, assembled and
#   run in v32sim) only when v32cc, v32as, v32sim and python3 are found
#   (PATH, or -DV32CC=... -DV32AS=... -DV32SIM=...; the environment
#   variables of the same names work too; inside v32tools the sibling
#   tools' builds are found as well).
# ----------------------------------------------------------------------------

cmake_minimum_required(VERSION 3.13...3.31)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
    message(FATAL_ERROR "V32BASIC: in-source CMake builds are not supported "
        "(they would overwrite the Makefile): cmake -S . -B build-cmake")
endif()
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# version: the single source is V32BASIC_VERSION in inc/V32BASIC.h
file(STRINGS "${CMAKE_CURRENT_SOURCE_DIR}/inc/V32BASIC.h" V32B_LINE
     REGEX "^#define[ \t]+V32BASIC_VERSION[ \t]+\"[^\"]*\"")
string(REGEX REPLACE "^#define[ \t]+V32BASIC_VERSION[ \t]+\"([^\"]*)\".*" "\\1" V32B_VERSION "${V32B_LINE}")
if(NOT V32B_VERSION)
    message(FATAL_ERROR "V32BASIC: could not read V32BASIC_VERSION from inc/V32BASIC.h")
endif()
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
             "${CMAKE_CURRENT_SOURCE_DIR}/inc/V32BASIC.h")
if(V32B_VERSION MATCHES "^([0-9][0-9][0-9][0-9])([0-9][0-9])([0-9][0-9])")
    set(V32B_NUMERIC "${CMAKE_MATCH_1}.${CMAKE_MATCH_2}.${CMAKE_MATCH_3}")
else()
    set(V32B_NUMERIC "0.0.0")
endif()

project(V32BASIC VERSION ${V32B_NUMERIC}
        DESCRIPTION "A QBasic-style BASIC for the Vircon32 console, translated to C for v32cc"
        HOMEPAGE_URL "https://github.com/wedge1020/V32BASIC"
        LANGUAGES C)

if(MSVC)
    message(FATAL_ERROR "V32BASIC: build with GCC or Clang (on Windows: MSYS2 + MinGW-w64)")
endif()

if(WIN32 AND CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
    get_filename_component(V32B_PF "${CMAKE_INSTALL_PREFIX}" DIRECTORY)
    set(CMAKE_INSTALL_PREFIX "${V32B_PF}/Vircon32" CACHE PATH "Install prefix" FORCE)
endif()
include(GNUInstallDirs)
if(WIN32)
    set(V32B_TOOLS_ROOT "v32tools")
    set(V32B_BINDIR "v32tools")
    set(V32B_MANDIR "v32tools/docs/V32BASIC/man")
else()
    set(V32B_TOOLS_ROOT "Vircon32/v32tools")
    set(V32B_BINDIR "${CMAKE_INSTALL_BINDIR}")
    set(V32B_MANDIR "${CMAKE_INSTALL_MANDIR}")
endif()
set(V32B_LIBDIR "${V32B_TOOLS_ROOT}/include/V32BASIC")
set(V32B_DOCDIR "${V32B_TOOLS_ROOT}/docs/V32BASIC")

add_executable(V32BASIC
    src/util.c src/lex.c src/parse.c src/sema.c src/tmx.c src/emit.c src/scripts.c src/main.c src/v32synth.c)
set_target_properties(V32BASIC PROPERTIES
    C_STANDARD 99 C_STANDARD_REQUIRED ON C_EXTENSIONS ON)
target_include_directories(V32BASIC PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/inc")
target_compile_options(V32BASIC PRIVATE -Wall -Wextra -Wno-unused-parameter -Wno-sign-compare)
target_compile_definitions(V32BASIC PRIVATE
    "V32BASIC_LIBDIR=\"${CMAKE_INSTALL_PREFIX}/${V32B_LIBDIR}\"")
if(UNIX)
    target_link_libraries(V32BASIC PRIVATE m)
endif()

message(STATUS "******** V32BASIC ********")
message(STATUS "Version: ${V32B_VERSION}")
message(STATUS "Install prefix: ${CMAKE_INSTALL_PREFIX} (translator in ${V32B_BINDIR}, run time in ${V32B_LIBDIR})")

# On Windows the DLLs the programs load from the toolchain (none when they are
# linked -static) are installed beside them: cmake/V32WindowsRuntime.cmake.
# CMake does not do this when cross-compiling (from Linux, say).
if(WIN32 AND NOT CMAKE_CROSSCOMPILING)
    include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/V32WindowsRuntime.cmake")
    install(TARGETS V32BASIC
            RUNTIME_DEPENDENCIES ${V32_WINDOWS_RUNTIME_OPTIONS}
            RUNTIME DESTINATION "${V32B_BINDIR}")
else()
    install(TARGETS V32BASIC RUNTIME DESTINATION "${V32B_BINDIR}")
endif()
install(FILES lib/V32BASIC/basrt.h lib/V32BASIC/basrt.c DESTINATION "${V32B_LIBDIR}")
install(FILES man/man1/V32BASIC.1 DESTINATION "${V32B_MANDIR}/man1")
# the translations: the Spanish and French pages in the manual's per-language trees (es/man1,
# fr/man1), the documents beside the English ones (make install picks one language with DEST_LANG)
foreach(lang es fr)
    if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/man/${lang}/man1/V32BASIC.1")
        install(FILES man/${lang}/man1/V32BASIC.1 DESTINATION "${V32B_MANDIR}/${lang}/man1")
    endif()
endforeach()
file(GLOB V32B_TR_README CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/README.es.md" "${CMAKE_CURRENT_SOURCE_DIR}/README.fr.md")
file(GLOB V32B_TR_DOCS CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/docs/*.es.md" "${CMAKE_CURRENT_SOURCE_DIR}/docs/*.fr.md")
if(V32B_TR_README)
    install(FILES ${V32B_TR_README} DESTINATION "${V32B_DOCDIR}")
endif()
if(V32B_TR_DOCS)
    install(FILES ${V32B_TR_DOCS} DESTINATION "${V32B_DOCDIR}/docs")
endif()
install(FILES README.md CHANGELOG.md LICENSE DESTINATION "${V32B_DOCDIR}")
install(FILES docs/USAGE.md DESTINATION "${V32B_DOCDIR}/docs")

if(NOT TARGET uninstall)
    configure_file(cmake/cmake_uninstall.cmake.in
                   "${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake" @ONLY)
    add_custom_target(uninstall
        COMMAND "${CMAKE_COMMAND}" -P "${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake")
endif()

option(BUILD_TESTING "Define the ctest tests" ON)
if(BUILD_TESTING)
    enable_testing()
    add_test(NAME version COMMAND V32BASIC --version)
    set_tests_properties(version PROPERTIES PASS_REGULAR_EXPRESSION "^V32BASIC ${V32B_VERSION}")
    # the run time it finds from the build tree: the source tree's (V32BASIC_LIB names it)
    add_test(NAME translate
             COMMAND V32BASIC "${CMAKE_CURRENT_SOURCE_DIR}/samples/classic.bas"
                     -o "${CMAKE_CURRENT_BINARY_DIR}/classic.c")
    find_program(V32B_SH NAMES sh bash)
    if(V32B_SH)
        add_test(NAME mancheck COMMAND "${V32B_SH}"
                 "${CMAKE_CURRENT_SOURCE_DIR}/tests/mancheck.sh"
                 "${CMAKE_CURRENT_SOURCE_DIR}/man/man1/V32BASIC.1")
        foreach(lang es fr)
            if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/man/${lang}/man1/V32BASIC.1")
                add_test(NAME mancheck_${lang} COMMAND "${V32B_SH}"
                         "${CMAKE_CURRENT_SOURCE_DIR}/tests/mancheck.sh"
                         "${CMAKE_CURRENT_SOURCE_DIR}/man/${lang}/man1/V32BASIC.1")
            endif()
        endforeach()
    endif()
    # the full suite needs the Vircon32 toolchain: v32cc, v32as, v32sim (and python3)
    foreach(tool V32CC V32AS V32SIM)
        string(TOLOWER "${tool}" name)
        if(NOT ${tool} AND DEFINED ENV{${tool}})
            set(${tool} "$ENV{${tool}}")
        endif()
        if(NOT ${tool})
            # the sibling tools as v32tools lays them out, then PATH: tools/<name> built with
            # make (bin/), or with v32tools' CMake backend (build/cmake/<name>, beside this tree)
            find_program(${tool} NAMES ${name}
                         HINTS "${CMAKE_CURRENT_SOURCE_DIR}/../${name}/bin"
                               "${CMAKE_CURRENT_BINARY_DIR}/../${name}"
                               "${CMAKE_CURRENT_BINARY_DIR}/../${name}/bin")
        endif()
    endforeach()
    find_program(V32B_PYTHON NAMES python3)
    if(V32B_PYTHON)
        # the Spanish and French pages keep pace with the English ones
        add_test(NAME checki18n COMMAND "${V32B_PYTHON}" -I
                 "${CMAKE_CURRENT_SOURCE_DIR}/tests/checki18n.py" "${CMAKE_CURRENT_SOURCE_DIR}")
    endif()
    if(V32B_SH AND V32CC AND V32AS AND V32SIM AND V32B_PYTHON)
        add_test(NAME regression COMMAND "${V32B_SH}"
                 "${CMAKE_CURRENT_SOURCE_DIR}/tests/run.sh" "$<TARGET_FILE:V32BASIC>")
        set_tests_properties(regression PROPERTIES
            ENVIRONMENT "V32CC=${V32CC};V32AS=${V32AS};V32SIM=${V32SIM};V32BASIC_LIB=${CMAKE_CURRENT_SOURCE_DIR}/lib/V32BASIC")
        message(STATUS "Full test suite: v32cc ${V32CC}, v32as ${V32AS}, v32sim ${V32SIM}")
    else()
        message(STATUS "Full test suite: off (it needs v32cc, v32as, v32sim and python3)")
    endif()
    set_tests_properties(translate PROPERTIES
        ENVIRONMENT "V32BASIC_LIB=${CMAKE_CURRENT_SOURCE_DIR}/lib/V32BASIC")
endif()

set(CPACK_PACKAGE_NAME "V32BASIC")
set(CPACK_PACKAGE_VENDOR "Matthew Haas")
set(CPACK_PACKAGE_CONTACT "Matthew Haas")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "${PROJECT_DESCRIPTION}")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/wedge1020/V32BASIC")
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
string(TOLOWER "${CMAKE_SYSTEM_NAME}" V32B_OS)
set(CPACK_PACKAGE_FILE_NAME "V32BASIC-${V32B_VERSION}-${V32B_OS}-${CMAKE_SYSTEM_PROCESSOR}")
if(WIN32)
    set(CPACK_GENERATOR "ZIP")
elseif(V32B_OS STREQUAL "linux")
    set(CPACK_GENERATOR "TGZ;DEB")
    set(CPACK_DEBIAN_PACKAGE_NAME "v32basic")   # Debian package names are lower case
    set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
else()
    set(CPACK_GENERATOR "TGZ")
endif()
include(CPack)
