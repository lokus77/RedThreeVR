Red Three VR 0.1.0 - Star Wars: Rogue Squadron III - Rebel Strike, recompiled for PC, in virtual reality
By LoKuS. Based on Red Three 0.3.1: https://github.com/TypingTurtle/red_three

YOU NEED YOUR OWN DISC IMAGE of the USA release (GLRE64) as .iso, .gcm, .ciso, .rvz or .wia.
This download has the game's code in recompiled form, but none of its data.

Requirements
  64-bit Windows 10 or 11, a CPU with AVX2 and a graphics card with Direct3D 12.
  For VR: a headset with OpenXR running before you start (Virtual Desktop, Quest Link or SteamVR).

Starting
  1. Unzip anywhere and run red_three.exe. If it can't find the disc, the launcher asks for it
     (a GLRE64.rvz next to red_three.exe is found by itself).
  2. VR: the launcher's VR tab > Play in VR, then close it and start again.
     On the monitor: run "red_three.exe --no-xr".
  3. The first time, the game says the memory card is damaged, because it is new: choose to format it.
  4. Spanish: DISPLAY tab > Language (Red Three's menus) and Game language (texts and subtitles; they are
     on the USA disc). Voices are English.

VR controls
  A, B, X, Y: the GameCube buttons of the same letter. Hold B for 1 second: skip a cutscene
  Triggers: L and R (brake and throttle; on foot R crouches)
  Left stick: steer / walk              Right stick: C-stick
  Right grip: Z                         Menu button: Start
  Left grip + left stick: orders to your squadron (D-pad)
  Right grip + right stick up / down: camera closer or farther in flight
  Right grip + right stick left / right: 3D depth
  Left stick click: Red Three's menu

Useful settings
  VR > Resolution: what is drawn per eye, from Low (1728) to Godlike (3200). Higher: sharper, and more
  work for the graphics card.
  VR > Invert Y axis in flight: stick up climbs. On foot and in menus nothing changes.
  AUDIO > Audio buffer: a bigger one if the sound is choppy.

Not tested in VR: two-player split screen, and not every mission and craft.

Everything of yours stays in user\ (portable). The Visual C++ runtime is included: nothing to install.
