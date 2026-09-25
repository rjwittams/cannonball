# -----------------------------------------------------------------------------
# CannonBall Windows Setup: SDL2 surface renderer, SDL2 as SDL2.dll
#
# Uses the official SDL2 development package for Visual C++
# (SDL2-devel-2.x-VC), whose cmake/sdl2-config.cmake links SDL2.dll through
# its import library, and header-only Boost. DirectInput comes from the
# Windows SDK, so the DirectX 8.1 SDK is not needed.
#
#   cmake -S cmake -B build -G Ninja -DTARGET=win64-sdl2.cmake
#         -Dboost_dir=<boost_1_xx_0> -Dsdl2_dir=<SDL2-2.x>/cmake
#   cmake --build build
#   copy <SDL2-2.x>\lib\x64\SDL2.dll build\
# -----------------------------------------------------------------------------

if(NOT boost_dir)
    message(FATAL_ERROR "Pass -Dboost_dir=<path to the Boost headers>")
endif()
if(NOT sdl2_dir)
    message(FATAL_ERROR "Pass -Dsdl2_dir=<SDL2-devel-VC>/cmake")
endif()

# No OPENGL: render through SDL's surface/renderer path.

# Platform Specific Libraries
set(platform_link_libs
    dxguid   # DirectInput force feedback (Windows SDK)
    dinput8  # DirectInput force feedback (Windows SDK)
)
