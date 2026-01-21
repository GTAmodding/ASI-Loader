cmake_minimum_required(VERSION 3.20)

project(ASI-Loader LANGUAGES CXX)

add_library(vorbisFile SHARED vorbisFile.cpp)

if (NOT MSVC)
    message(FATAL_ERROR "This project must be compiled using MSVC.")
endif()

target_compile_options(vorbisFile PRIVATE
        /GS-
        /GF
        $<$<CONFIG:Release>:/O2>
)

target_link_options(vorbisFile PRIVATE
        /NODEFAULTLIB
        /ENTRY:_DllMainCRTStartup@12
)

target_link_libraries(vorbisFile PRIVATE
        Kernel32.lib
        User32.lib
        LIBCMT.lib
        libvcruntime.lib
        libucrt.lib
        libcpmt.lib
)

set_target_properties(vorbisFile PROPERTIES
        MSVC_RUNTIME_LIBRARY "MultiThreaded"
)