cmake_minimum_required(VERSION 3.16)
project(zombiegld VERSION 0.0.1)

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 17)

if(WIN32)
    set(GAME_DLL_EXT ".dll")
elseif(ANDROID)
    set(GAME_DLL_EXT ".so")
else()
    set(GAME_DLL_EXT ".so")
endif()

set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/game/dlls)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/games/dlls)

add_subdirectory(src)