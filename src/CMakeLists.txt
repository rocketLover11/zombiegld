add_library(hl SHARED
    dlls/hl.cpp
    dlls/player.cpp
    dlls/zombie.cpp
    dlls/wave_manager.cpp
    dlls/weapons.cpp
)
target_include_directories(hl PRIVATE
    ${CMAKE_SOURCE_DIR}/hlsdk/dlls
    ${CMAKE_SOURCE_DIR}/hlsdk/engine
    ${CMAKE_SOURCE_DIR}/hlsdk/common
    ${CMAKE_SOURCE_DIR}/hlsdk/pm_shared
)
set_target_properties(hl PROPERTIES PREFIX "")

add_library(client SHARED
    cl_dlls/hud.cpp
    cl_dlls/hud_wave.cpp
    cl_dlls/input.cpp
)
target_include_directories(client PRIVATE
    ${CMAKE_SOURCE_DIR}/hlsdk/cl_dll
    ${CMAKE_SOURCE_DIR}/hlsdk/engine
    ${CMAKE_SOURCE_DIR}/hlsdk/common
    ${CMAKE_SOURCE_DIR}/hlsdk/pm_shared
)
set_target_properties(client PROPERTIES PREFIX "")