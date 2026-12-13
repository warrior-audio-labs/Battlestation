# Battlestation

About this project:

This is battle station by Warrior Audio Labs. Battle station  is a combined set of plugins for the VCV rack Software modular synthesizer  environment.   Each of these plugins is completely accessible and compatible with the rack access solution. Rack access is a  accessibility solution that makes VCV Rack accessible to blind and visually impaired users who are using screen readers.  Each of these plugins and their README's has been completely vibe coded with AI, apart from the description part of the README's and this description, which I have written myself. Some of these plugins were vibe coded because they served a need, i. e., a particular kind of module I wanted to use or needed to use for my setup was not accessible to me. Some of them I vibe coded because I thought the concepts and ideas would be cool to use. If you are a developer, feel free to contribute to this project if you are so inclined. A note regarding development: please read the document designing for rack access before you begin your development process, There is a tool called Rack Access, which Warrior Audio Labs has also released. It enables you to Audit the VCV modules you may be making for accessibility, and it makes recommendations as to how they can be made more accessible and compatible with the Rack Access Accessibility solution.


Download Instructions for users:

If you are a user wanting to download the suite of plugins, downloads can be found under the Releases section. Every individual operating system has its own zip folder containing all of the plugins and their associated README's.

Battlestation is the Warrior Audio Labs bundle: every plugin in one download,
one folder per plugin, each folder holding that platform’s `.vcvplugin`
package and the plugin’s user-facing `README.md`.

## Downloading and installing

1. Download the zip for your platform from this repository’s Releases:
   `Battlestation-<version>-mac-arm64.zip`,
   `Battlestation-<version>-mac-x64.zip`,
   `Battlestation-<version>-win-x64.zip`, or
   `Battlestation-<version>-lin-x64.zip`.
2. Unzip it. You get one folder per plugin, for example:

   ```
   Distortion/
     Distortion-<version>-mac-arm64.vcvplugin
     README.md
   SampleRateReducer/
     SampleRateReducer-<version>-mac-arm64.vcvplugin
     README.md
   ```

3. Install each plugin by copying its `.vcvplugin` file (or unzipping the
   package) into Rack’s user plugins folder — `plugins-mac-arm64/` on macOS
   ARM64, `plugins-mac-x64/` on macOS Intel, `plugins-win-x64/` on Windows,
   `plugins-lin-x64/` on Linux, inside your `Documents/Rack2` folder — then
   restart Rack.
4. Read each plugin folder’s `README.md` for its VoiceOver/RackAccess usage
   guide before patching.

Individual plugins are also released separately in their own repositories;
Battlestation simply collects the latest release of each into one place.
Every Battlestation release also attaches each plugin’s individual
`.vcvplugin` packages (one per platform) as separate downloads, so you can
take a single plugin without downloading the whole bundle.

## Contents

The bundle is assembled by `scripts/build-bundle.sh` from the latest GitHub
release of every repository listed in `plugins.txt`, together with that
repository’s main-branch `README.md`. Adding a plugin to the bundle is one
line in `plugins.txt` plus a new bundle tag.

| Plugin folder | Source repository | What it is |
|---|---|---|
| `Distortion` | [warrior-audio-labs/Distortion](https://github.com/warrior-audio-labs/Distortion) | Polyphonic distortion: tanh/hard/foldback curves, tone, asymmetry, bit crush |
| `SampleRateReducer` | [warrior-audio-labs/SampleRateReducer](https://github.com/warrior-audio-labs/SampleRateReducer) | Sample-rate reduction: sample/average hold, bit crush, smoothing |
| `Quant8` | [warrior-audio-labs/Quant8](https://github.com/warrior-audio-labs/Quant8) | Eight-channel polyphonic quantizer: 28 scales, Scala files, Colundi, voice split |
| `ClockStep` | [warrior-audio-labs/ClockStep](https://github.com/warrior-audio-labs/ClockStep) | Clock divider/multiplier: 8 channels, per-channel swing, BPM readout |
| `EasyCords` | [warrior-audio-labs/EasyCords](https://github.com/warrior-audio-labs/EasyCords) | Chord generator: 27 chord types, inversions, detune spread, MIDI learn |
| `SampleJockey` | [warrior-audio-labs/SampleJockey](https://github.com/warrior-audio-labs/SampleJockey) | 16-slot sample player: crossfader groups, per-slot effects chains |
| `SuperColour` | [warrior-audio-labs/SuperColour](https://github.com/warrior-audio-labs/SuperColour) | Four-voice supersaw oscillator: saw-square morph, hard sync, spread, stereo out |
| `TropicStep` | [warrior-audio-labs/TropicStep](https://github.com/warrior-audio-labs/TropicStep) | 8-part rhythm sequencer: pattern banks, variation, probability, focused step editing |
| `TropicRaine` | [warrior-audio-labs/TropicRaine](https://github.com/warrior-audio-labs/TropicRaine) | 1-voice melody sequencer: scales, transpose, conditions, focused step editing |
| `UltraTropic` | [warrior-audio-labs/UltraTropic](https://github.com/warrior-audio-labs/UltraTropic) | Generative arpeggiator: stored/live engines, 8 shapes and characters, chord mode |
| `DrumSampler` | [warrior-audio-labs/DrumSampler](https://github.com/warrior-audio-labs/DrumSampler) | 8-slot drum sampler: per-slot pitch/CV, loop/choke, time stretch, stereo mix |
| `MelodySampler` | [warrior-audio-labs/MelodySampler](https://github.com/warrior-audio-labs/MelodySampler) | 8-slot polyphonic melodic sampler: pitch tracking, ADSR, loop slices, polyphony |
| `BreakMangler` | [warrior-audio-labs/BreakMangler](https://github.com/warrior-audio-labs/BreakMangler) | 8-slot break slicer: slice modes, pattern banks, focused step editor, recording |
| `TriVoiceDrums` | [warrior-audio-labs/TriVoiceDrums](https://github.com/warrior-audio-labs/TriVoiceDrums) | Three-part drum synthesis: drum, snare, FM hat, master saturation/compression |

## For VoiceOver reviewers

Each plugin’s bundled README is the user-facing guide written for blind
screen-reader users: tab-order walkthroughs, spoken values for every control,
and CV behaviour. Start with the README in the plugin folder you are about to
patch.

## Licence

Every plugin in the bundle is free software under the GNU General Public
License v3.0 or later; see the `LICENSE` file inside each plugin package.
