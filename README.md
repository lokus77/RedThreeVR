**English** | [Español](README_ES.md)

# Red Three VR

PCVR version of the recomp of **Star Wars: Rogue Squadron III – Rebel Strike** (GameCube), by LoKuS.

Based on Red Three 0.3.1: https://github.com/TypingTurtle/red_three

**No game data is included**: you need your own disc image of the USA version (`GLRE64`), as `.iso`,
`.gcm`, `.ciso`, `.rvz` or `.wia`, both for the downloads and to build it yourself. No other disc is
needed, not even to play in Spanish.

**Download**: the Windows zip is on the [Releases](../../releases) page. Unzip it anywhere and run
`red_three.exe`; if it can't find the disc, the launcher asks for it (a `GLRE64.rvz` next to
`red_three.exe` is found by itself). The zip is portable (everything of yours stays in its `user`
folder) and includes the Visual C++ runtime. The first time, the game says the memory card is
damaged, because it is new: choose to format it.

## Virtual reality

- A headset with OpenXR running before you start: Virtual Desktop, Quest Link or SteamVR.
- The launcher's **VR** tab > **Play in VR** starts in the headset from the next start;
  `red_three.exe --xr` does it for one run and `red_three.exe --no-xr` starts on the monitor.
- Missions in stereoscopic 3D with head tracking, flying, on foot and in walkers, with the HUD at a
  fixed distance. Menus, hangar and cinematics are on a virtual screen, with adjustable 3D depth in
  the hangar and cinematics.
- The Touch controllers vibrate when the game uses its rumble. No gamepad is needed, but one works.

The VR tab:

| Setting | What it does |
|---|---|
| Refresh rate | the headset's: its own, 72, 80, 90 or 120 Hz (the game stays at 60 fps) |
| Resolution | lines drawn per eye, from Low (1728) to Godlike (3200), the headset's own, or as on the Display page |
| Stereo 3D in flight | off: everything on the virtual screen |
| HUD distance | near to very far |
| View range | how far around the game's camera the world is drawn (3x to 8x). Higher if ground is missing at the sides; lower if distant things appear late |
| Reset camera zoom | undoes the zoom made with the right grip |
| Invert Y axis in flight | stick up climbs, stick down dives. Only in craft: on foot, in walkers and in menus nothing changes |
| Targeting computer toggles | Y switches it on and off, instead of holding it |
| Screen size / depth | the virtual screen |

### Touch controllers

| Control | What it does |
|---|---|
| A, B, X, Y | the GameCube buttons of the same letter (hold B for 1 second: skip a cutscene) |
| Triggers | L and R (brake and throttle in flight; on foot R crouches) |
| Left stick | steer / walk |
| Right stick | C-stick |
| Right grip | Z |
| Left grip + left stick | D-pad: orders to your squadron |
| Right grip + right stick up / down | camera closer or farther in flight |
| Right grip + right stick left / right | 3D depth |
| Menu button | Start |
| Left stick click | opens Red Three's menu |

### Known problems in VR

- The pause menu's background is a still picture that follows your head.
- Two-player split screen has not been tested in VR, and not every mission and craft has been either.
- Red Three's own problems are in [docs/KNOWN_ISSUES.md](docs/KNOWN_ISSUES.md).

## Spanish

Spanish texts and subtitles are already on the USA disc: DISPLAY > Game language > Español. Voices
stay in English: no release of the game has Spanish ones. The **Language** setting, separate, puts
Red Three's own launcher and menus in Spanish.

## Building (Windows)

You need Python 3, Visual Studio 2022 Build Tools with the C++ workload and its Clang tools, CMake
3.25 or newer and Ninja. Clone this repository with `--recursive` and, from its folder:

```powershell
# 1. Extract the code the game keeps inside its data files (without it, cinematics run slowly)
python tools/extract_resource_code.py "<your Rebel Strike.rvz>" ../rescode

# 2. Build (30 minutes or more the first time)
powershell -ExecutionPolicy Bypass -File tools\build.ps1 -Disc "<your Rebel Strike.rvz>" -BuildDir build\rs -CMakeArgs "-DR2_GAME=GLRE64 -DR2_EXTRA_CODE=<full path to rescode>"

# 3. Run
build\rs\red_three.exe
```

The C++ code generated from your disc stays in `build/`: don't commit or share it.

`tools\make_release_vr.ps1` packs the build into `build\release-vr\RedThreeVR-v<version>-windows-x64.zip`.

## Playing

- **Menu**: F1, or Back on a controller, opens the same settings as the launcher.
- **Controllers**: Xbox, PlayStation and most others. On an Xbox controller the face buttons match by
  letter. They can be remapped on the Controls page.
- **Keyboard**: WASD or arrows fly, Space = A, Left Shift = B, E = X, Q = Y, R = Z, 1 / 2 = L / R,
  Enter = Start, TFGH = D-pad, IJKL = C-stick.
- **Keys**: F11 fullscreen, F5 save state, F8 load state, F6 / F7 change slot.
- **Dither pattern** (DISPLAY): the GameCube's own, which shows as a grid in the sky at high resolution.
  Off by default.
- **Cheats**: every passcode of the game as a switch, in the Cheats tab.
- **Your files**: settings, memory card, save states, logs and shader cache are in `user`, next to
  `red_three.exe`. To update, unzip the new version and copy that folder into it.

The rest (co-op and versus, graphics, sound, texture packs) is as in Red Three: see
[its README](docs/RED_THREE_README.md).

## Reporting a problem

Say what happened and where in the game, your headset and how it connects (Virtual Desktop, Quest
Link, SteamVR), and attach that session's log from `user\logs`. Please report VR version problems
here, not to Red Three's or Red Two's authors.

## Credits

- [Red Three](https://github.com/TypingTurtle/red_three), by TypingTurtle: the recompilation of Rebel
  Strike this version is based on. The fixes it borrowed are listed in
  [its README](docs/RED_THREE_README.md#borrowed-fixes).
- [Red Two](https://github.com/gminustwo/red_two), by gminustwo and contributors: the recompiler,
  runtime, graphics, audio, menus and launcher Red Three comes from.
- [Red Two VR](https://github.com/lokus77/RedTwoVR), by LoKuS: the VR part and the Spanish menus.
- [Aurora](https://github.com/encounter/aurora) does the drawing;
  [OpenXR](https://github.com/KhronosGroup/OpenXR-SDK), by Khronos, talks to the headset.

## Legal

Released under the [MIT License](LICENSE). It covers this repository's own code only, not the game's
code that a build (and the downloads) contain in recompiled form.

This repository contains no code or assets from the game. Star Wars, Rogue Leader and Rebel Strike
are trademarks of Lucasfilm Ltd.; GameCube is a trademark of Nintendo. This project isn't affiliated
with or endorsed by them.
