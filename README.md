NetRadiant Very Custom
=================
The open-source, cross-platform level editor for id Tech based games.  

NetRadiant Very Custom is a fork of NetRadiant-custom which is a fork of NetRadiant  
(GtkRadiant 1.4&rarr;massive rewrite&rarr;1.5&rarr;NetRadiant&rarr;NetRadiant-custom&rarr;this)

## Changes from NetRadiant-Custom
* Removed SVG icons
* Entity inspector now uses a combobox (drop down list) to show classnames
* Entity inspector now shows friendly names as defined in FGD/ENT files instead of their raw key name
* The entity inspector no longer allows changing the classname of point entities to brush entity classnames, or vice versa
* Fixed OpenGL fonts not being scaled by the system DPI (mostly fixing tiny text in the viewports)
* Added the Qt Advanced Docking System (wip)
* Removed the window layout preferences (the docking system can do any of them)
* Fixed build menu parsing merging default build menu with user build menu and breaking build variables

## Changes that I would like to have
* Remove the gamepack system

## Building
> [!NOTE] This is only tested on Windows via MSYS2.
> Unlike NetRadiant-Custom, this repository is only tested and built on Windows, and the Makefiles may not work perfectly on Unix platforms. Gamepacks are also not downloaded.

### Dependencies
To build NetRadiant Very Custom, the following dependencies are required:
* MSYS2 (MINGW64 - not UCRT)
* The following MSYS2 packages:
	* base-devel 
	* mingw-w64-x86_64-toolchain
	* mingw-w64-x86_64-qt5-base
	* mingw-w64-x86_64-qt5-svg
	* mingw-w64-x86_64-assimp
	* mingw-w64-x86_64-libxml2 
	* git
	* unzip
	* p7zip

Additionally, because the [Qt Advanced Docking System](https://github.com/githubuser0xFFFF/Qt-Advanced-Docking-System) no longer publishes builds neither for Qt5 nor MINGW64, 
you will need to build it from source.

--------

### Building Qt Advanced Docking System

1. Clone the [Qt Advanced Docking System](https://github.com/githubuser0xFFFF/Qt-Advanced-Docking-System) repository.  


2. Using the MSYS2 MINGW64 console, enter the cloned repository and run this command to generate the CMake projects: 
	
	`cmake -S . -B build-mingw -G "MinGW Makefiles" -DCMAKE_INSTALL_PREFIX=/mingw64 -DBUILD_EXAMPLES=OFF -DQT_VERSION_MAJOR=5 -DCMAKE_BUILD_TYPE=Release`.


3. Then, to actually build the Qt Advanced Docking System, run the command: 
`cmake --build build-mingw --parallel 2`.


4. To install the Qt Advanced Docking System into the MSYS2 MINGW64 environment, so that it can be used by Radiant's makefiles, run the command: `cmake --install build-mingw`.

--------

### Building Radiant
1. Run the command: `make MAKEFILE_CONF=msys2-Makefile.conf -j4`.

If this command completes successfully, Radiant will be built and copied to the `install` directory.

To build a debug build, add the flag `BUILD=debug` to the end of the make command.  
To debug a debug build, `gdb` can be used. From the root of the repository, run the command: `gdb -ex "handle SIGTRAP nostop noprint nopass" -batch -ex "run" -ex "bt" ./install/radiant.exe`

> [!NOTE] Speeding up compile times
> These flags can speed up compile times by disabling time-consuming operations (checking for dependencies, copying files): `DEPENDENCIES_CHECK=off`, `INSTALL_DATA=no`, `INSTALL_DLLS=no`.
