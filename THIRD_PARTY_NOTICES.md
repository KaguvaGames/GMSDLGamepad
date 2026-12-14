# Third-party notices

## SDL 3.4.22

GMSDLGamepad contains a part of [SDL](https://github.com/libsdl-org/SDL) 3.4.22 (controllers, joysticks, haptic, sensors, HIDAPI),
unchanged, in `source/GMSDLGamepad_gml/extensions/GMSDLGamepad/source/third_party/SDL`, and six of its Java files, unchanged, in
`AndroidSource/Java/org/libsdl/app` (`SDL.java`, `SDLActivity.java` and `GMSDL.java` there are GMSDLGamepad's own, not SDL's).
zlib licence:

```
Copyright (C) 1997-2026 Sam Lantinga <slouken@libsdl.org>
  
This software is provided 'as-is', without any express or implied
warranty.  In no event will the authors be held liable for any damages
arising from the use of this software.

Permission is granted to anyone to use this software for any purpose,
including commercial applications, and to alter it and redistribute it
freely, subject to the following restrictions:
  
1. The origin of this software must not be misrepresented; you must not
   claim that you wrote the original software. If you use this software
   in a product, an acknowledgment in the product documentation would be
   appreciated but is not required. 
2. Altered source versions must be plainly marked as such, and must not be
   misrepresented as being the original software.
3. This notice may not be removed or altered from any source distribution.

```

Some of its files name other authors (Valve Corporation, Collabora Ltd., Simon Wood, Katharine Chui, Mitchell Cairns, Max Maisel, Zuiki
Inc., Gareth McCaughan); they are under the same terms, or public domain, as the head of each file says.

## hidapi

SDL contains a changed [hidapi](https://github.com/libusb/hidapi), which offers three licences. GMSDLGamepad uses it under the
original one:

```
 HIDAPI - Multi-Platform library for
 communication with HID devices.

 Copyright 2009, Alan Ott, Signal 11 Software.
 All Rights Reserved.
 
 This software may be used by anyone for any reason so
 long as the copyright notice in the source files
 remains intact.
```
