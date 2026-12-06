<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This is a project that generates [Linear Timecode (LTC)](https://en.wikipedia.org/wiki/Linear_timecode), most commonly used for audio and/or video syncronization. LTC is a digital signal, though it is often captured and recorded as an audio signal and this project is designed to work with the [Tiny Tapeout Audio PMOD](https://github.com/MichaelBell/tt-audio-pmod), to output a signal suitable for audio and video equipment.

The project uses multiple counters to maintain time and framecount, with serial output of the LTC (80 bit frames, biphase mark code) being output on a single pin.

This is the slightly updated version compared to the eg. the one on [TTGF0.2](https://tinytapeout.com/chips/ttgf0p2/tt_um_flummer_ltc), that adds support for 29.97 fps and drop frame and fixes a few bugs.

## How to test

### Setup

The project should have a 24 MHz clock signal applied and after reset, will start out with a 01:00:00:00 timecode and starts to count.

### Configuration using inputs/switches on the demo board

Framerate is controlled using inputs ui[2] and ui[3]

| FR1/ui[3] | FR0/ui[2] | Framerate | 7 Seg Debug    | Comment                     |
| --------- | --------- | --------- | -------------- | --------------------------- |
| 0         | 0         | 24        | 4              |                             |
| 0         | 1         | 25        | 5              |                             |
| 1         | 0         | 29.97     | 9              | Should also use drop frame  |
| 1         | 1         | 30        | 3              |                             |

Drop frame can be enabled with ui[4] (active high). It can be enabled and will be applied to all framerates, but it only really makes sense for 29.97 fps, where it should always be applied to follow LTC specification and keep the time from drifting.

## External hardware

This should work with the audio PMOD connected to the bidirectional port, to give levels useable for audio gear.

If you have line level audio input on your computer (or using a USB audio interface), there are software that can listen to the input and show the timecode (https://timecodesync.com/ have a free to download and use tool for macOS and Windows).

**It is possible to listen to this "audio", but it is not a pleasant sound, so be careful if you use headphones or powerfull speakers**

If testing with a logic analyzer or similar, uio[7] can be directly connected (3.3v digital signal) and referenced to GND.