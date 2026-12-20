# Nucleus Co-Op

Nucleus Co-Op is a tool for Windows that allows split-screen play on many games that do not initially support it.
Its purpose is to make it as easy as possible for the average user to play games locally.
Essentially, Nucleus opens multiple instances of the same game with sym-linked files, each with its own customized version of xinput libraries that will only answer to ony specific gamepad instance.

Support its development by donating! 

Patreon: https://www.patreon.com/distro

Subscribe to our subreddit: https://www.reddit.com/r/nucleuscoop/

Join our Discord: https://discord.gg/jrbPvKW

![alt text](https://raw.githubusercontent.com/lucasassislar/nucleuscoop/gh-pages/images/ncoopv10.jpg)

# How does it work?
Starting from Alpha 4, all games use a generic handler that can handle pretty much all situations.
To add a new game, you can just create a new *.js file in the games folder, and describe what your game needs to run.
Now, what the GenericHandler actually does?

When the user hits play:
- If the game needs modifications to the save files, we backup them so when the splitscreen session ends we can return all the configurations back to normal.
- The app symlinks the entire game folder to the Data folder, so we can launch each instance of the game with custom DLLs.
- Runs the JavaScript engine, so any custom code that needs to be executed by player ID runs
- We copy a custom xinput dll specific for each gamepad: Each xinput passthroughs a specific gamepad input to the 1st gamepad (xinput1 just passthroughs, xinput2 passes to 2, i.e).
- If needed, we extract SmartSteamEmu and start the game using it.
- Now we keep track of the processes, looking for the launcher and the actual game window, so we can position it correctly on the screen.


# How to help with development?
If you want to contribute code, here is a brief summary of what you need to begin developing:

The application targets .NET Framework 4.0, 4.5, and 4.6.1 and includes native C++ projects plus an SDK-style .NET Standard project. On Windows, use Visual Studio 2019 Build Tools (or Visual Studio 2019) with the .NET desktop and C++ build tools, the Windows 10 SDK, the .NET Framework 4.0, 4.5, and 4.6.1 targeting packs, and .NET SDK 5.0.408. SDK 5.0.408 is out of support, but is compatible with the repository's VS2019 MSBuild; newer SDKs require a newer MSBuild version. Visual Studio 2022 cannot build the projects targeting .NET Framework 4.0 through 4.5.1.

Initialize the source submodules and restore the legacy `packages.config` dependencies:

```powershell
git submodule update --init --recursive
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\restore-packages.ps1
Set-Location .\Master
```

Then build the Debug solution with the Visual Studio 2019 MSBuild:

```powershell
$msbuild = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\2019\BuildTools\MSBuild\Current\Bin\MSBuild.exe"
$env:DOTNET_ROOT = Join-Path $env:USERPROFILE '.dotnet'
$env:PATH = "$env:DOTNET_ROOT;$env:PATH"
& $msbuild .\NucleusCoop.sln /m /p:Configuration=Debug '/p:Platform=Any CPU' /restore
```

The solution also references `..\..\zerofox\nucleuscoop\Master\NucleusGaming\Nucleus.Gaming.ZeroFox.csproj` from both the solution and the app project. That dependency is not included as a submodule; make it available at that path before building.

For editing game handler JavaScript files, use Visual Studio Code and Process Explorer.


## Built With

* [x360ce](https://github.com/x360ce/x360ce)
* [x360ce (branch used)](https://github.com/lucasassislar/x360ce)
