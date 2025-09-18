workspace "NavMeshTools"
    configurations { "Debug", "Release" }
    platforms { "x32", "x64" }
    targetdir "../bin/"
	objdir "obj/%{cfg.platform}/%{cfg.buildcfg}"
    language "C++"
    includedirs {
        "..",
		"../libs",
		"../libs/navmeshscene",
		"../libs/recastnavigation/Common",
        "../libs/recastnavigation/Detour/Include",
        "../libs/recastnavigation/DetourTileCache/Include",
		"../libs/recastnavigation/DetourCrowd/Include",
		"../libs/recastnavigation/Recast/Include",
        "../libs/recastnavigation/Contrib/fastlz",
    }
    flags {
        "C++11",
        "StaticRuntime",
    }

    filter "configurations:Debug"
    defines { "_DEBUG" }
    flags { "Symbols" }
    libdirs { }
    filter "configurations:Release"
    defines { "NDEBUG" }
    libdirs { }
    optimize "On"
    filter { }  
    
project "recastnavigation"
    kind "StaticLib"
    targetname "recastnavigation"
    files {
        "../libs/recastnavigation/Common/**",
		"../libs/recastnavigation/Detour/**",
        "../libs/recastnavigation/DetourTileCache/**",
		"../libs/recastnavigation/DetourCrowd/**",
		"../libs/recastnavigation/Recast/**",
        "../libs/recastnavigation/Contrib/fastlz/**",
    }	
    
project "navmeshscene"
    kind "StaticLib"
    targetname "navmeshscene"
    files {
        "../libs/navmeshscene/*.h",
        "../libs/navmeshscene/*.cpp",
		"../libs/aoi/*.h",
        "../libs/aoi/impl/*.h",
    }

    
project "example1"
    kind "ConsoleApp"
    targetname "example1"
    libdirs { "../bin" }
    links { "navmeshscene", "recastnavigation" }
    files {
        "../example1/*.h",
        "../example1/*.cpp",
    }
    

if os.is("windows") then
    
project "example2"
    kind "ConsoleApp"
    targetname "example2"
    includedirs {
        "../example2/Contrib/SDL/include/",
        "../example2/Contrib/",
        "../example2/DebugUtils/Include/",
        "../example2/RecastDemo/Include/",
    }
    libdirs { "../bin" }
    links { "navmeshscene", "recastnavigation" }
    files {
        "../example2/**",
    }
    defines { "WIN32", "_WINDOWS", "_CRT_SECURE_NO_WARNINGS", "_HAS_EXCEPTIONS=0" }


    configuration { "linux", "gmake" }
	buildoptions { 
		"`pkg-config --cflags sdl2`",
		"`pkg-config --cflags gl`",
		"`pkg-config --cflags glu`" 
	}
	linkoptions { 
		"`pkg-config --libs sdl2`",
		"`pkg-config --libs gl`",
		"`pkg-config --libs glu`" 
	}


    configuration { "windows" }
	includedirs {
            "../example2/Contrib/SDL/include",
        }
        
	links { 
		"glu32",
		"opengl32",
		"SDL2",
		"SDL2main",
	}
        filter { "platforms:x32" }
            libdirs { "../example2/Contrib/SDL/lib/x86" }
            postbuildcommands {
                -- Copy the SDL2 dll to the Bin folder.
                '{COPY} "%{wks.location}../example2/Contrib/SDL/lib/x86/SDL2.dll" "%{cfg.targetdir}"'
            }
        filter { "platforms:x64" }
            libdirs { "../example2/Contrib/SDL/lib/x64" }
            postbuildcommands {
                -- Copy the SDL2 dll to the Bin folder.
                '{COPY} "%{wks.location}../example2/Contrib/SDL/lib/x64/SDL2.dll" "%{cfg.targetdir}"'
            }
end


project "test1"
    kind "ConsoleApp"
    targetname "test1"
    libdirs { "../bin" }
    links { "navmeshscene", "recastnavigation" }
    files {
        "../tests/test1/*.h",
        "../tests/test1/*.cpp",
    }

project "test2"
    kind "ConsoleApp"
    targetname "test2"
    libdirs { "../bin" }
	includedirs {
		"../libs/aoi",
		"../libs/aoi/impl",
    }
    files {
        "../tests/test2/*.h",
        "../tests/test2/*.cpp",

    }
    
project "test3"
    kind "ConsoleApp"
    targetname "test3"
    libdirs { "../bin" }
	includedirs {
		"../libs/aoi",
        "../libs/aoi/impl",
    }
    files {
        "../tests/test3/*.h",
        "../tests/test3/*.cpp",
    }
    