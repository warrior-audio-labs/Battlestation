# Battlestation

About this project:

This is battle station by Warrior Audio Labs. Battle station  is a combined set of plugins for the VCV rack Software modular synthesizer  environment.   Each of these plugins is completely accessible and compatible with the rack access solution. Rack access is a  accessibility solution that makes VCV Rack accessible to blind and visually impaired users who are using screen readers.  Each of these plugins and their README's has been completely vibe coded with AI, apart from the description part of the README's and this description, which I have written myself. Some of these plugins were vibe coded because they served a need, i. e., a particular kind of module I wanted to use or needed to use for my setup was not accessible to me. Some of them I vibe coded because I thought the concepts and ideas would be cool to use. If you are a developer, feel free to contribute to this project if you are so inclined. ## Very important document

**[Designing for Rack Access](docs/Designing%20for%20Rack%20Access.md)** — read this before developing VCV Rack modules for RackAccess compatibility. It explains the accessibility, control, naming, layout, and testing rules that make modules usable with VoiceOver and RackAccess.

A note regarding development: please read the document [Designing for Rack Access](docs/Designing%20for%20Rack%20Access.md) before you begin your development process. There is also a tool called Rack Access, which Warrior Audio Labs has also released. It enables you to audit the VCV modules you may be making for accessibility, and it makes recommendations as to how they can be made more accessible and compatible with the RackAccess accessibility solution.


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
| `Comp8` | [warrior-audio-labs/Comp8](https://github.com/warrior-audio-labs/Comp8) | Eight-part tape compressor bank: stereo master bus, focused part editor, poly routing |
| `DSQ` | [warrior-audio-labs/DSQ](https://github.com/warrior-audio-labs/DSQ) | Generative drum sequencer: 64 steps, rhythm modes, transform system with undo |
| `MSQ` | [warrior-audio-labs/MSQ](https://github.com/warrior-audio-labs/MSQ) | Generative melody sequencer: root/scale/octave range, transform system incl. Glissando/Arpeggio |
| `SGS300` | [warrior-audio-labs/SGS300](https://github.com/warrior-audio-labs/SGS300) | Wavetable complex oscillator |
| `SGS301` | [warrior-audio-labs/SGS301](https://github.com/warrior-audio-labs/SGS301) | Analog complex oscillator |
| `SGS302` | [warrior-audio-labs/SGS302](https://github.com/warrior-audio-labs/SGS302) | Quad function generator |
| `SGS303` | [warrior-audio-labs/SGS303](https://github.com/warrior-audio-labs/SGS303) | Dual arbitrary function generator / sequencer |
| `SGS304` | [warrior-audio-labs/SGS304](https://github.com/warrior-audio-labs/SGS304) | Quad sequential voltage source |
| `SGS305` | [warrior-audio-labs/SGS305](https://github.com/warrior-audio-labs/SGS305) | Source of uncertainty |
| `SGS306` | [warrior-audio-labs/SGS306](https://github.com/warrior-audio-labs/SGS306) | Uncertainty source and dual filter |
| `SGS307` | [warrior-audio-labs/SGS307](https://github.com/warrior-audio-labs/SGS307) | Quad control voltage processor |
| `SGS308` | [warrior-audio-labs/SGS308](https://github.com/warrior-audio-labs/SGS308) | Triple envelope tracker and preamplifier |
| `SGS309` | [warrior-audio-labs/SGS309](https://github.com/warrior-audio-labs/SGS309) | Frequency shifter and balanced modulator |
| `SGS310` | [warrior-audio-labs/SGS310](https://github.com/warrior-audio-labs/SGS310) | Quad dynamics manager (lowpass gates) |
| `SGS311` | [warrior-audio-labs/SGS311](https://github.com/warrior-audio-labs/SGS311) | Triple morphing filter |
| `SGS312` | [warrior-audio-labs/SGS312](https://github.com/warrior-audio-labs/SGS312) | Spectral processor |
| `SGS313` | [warrior-audio-labs/SGS313](https://github.com/warrior-audio-labs/SGS313) | Combined Music Easel voice |
| `SGS314` | [warrior-audio-labs/SGS314](https://github.com/warrior-audio-labs/SGS314) | Standalone spring reverb |
| `LibrarianLegend` | [warrior-audio-labs/LibrarianLegend](https://github.com/warrior-audio-labs/LibrarianLegend) | Multi-track recorder: arm/count-in, timed auto-stop, auto-start on signal, MIDI learn |
| `ConFlyp` | [warrior-audio-labs/ConFlyp](https://github.com/warrior-audio-labs/ConFlyp) | MIDI context switching: 16 contexts x 4 mappings x 92 assignments, staged learn |
| `Crossfire` | [warrior-audio-labs/Crossfire](https://github.com/warrior-audio-labs/Crossfire) | DJ crossfader mixer (8ch + expander): FX slots, master stage, poly recording out |
| `DigiDreamDrums` | [warrior-audio-labs/DigiDreamDrums](https://github.com/warrior-audio-labs/DigiDreamDrums) | Digital percussion synth: 6 parts x 2 layers, waveguide resonator, saturation/compression |
| `FutureDrums` | [warrior-audio-labs/FutureDrums](https://github.com/warrior-audio-labs/FutureDrums) | 8-voice drum synth: 8 selectable algorithms per voice, assignable CV, master stage |
| `SessionMod` | [warrior-audio-labs/SessionMod](https://github.com/warrior-audio-labs/SessionMod) | Session-view modulation launcher: 64 scenes, follow actions, 8 assignable outputs |
| `ColliderSynth` | [warrior-audio-labs/ColliderSynth](https://github.com/warrior-audio-labs/ColliderSynth) | Ambika-style hybrid polysynth: 6 voices, dual oscillators, modelled ladder filters, mod matrix |
| `fd16` | [warrior-audio-labs/fd16](https://github.com/warrior-audio-labs/fd16) | 16-channel stereo mixer (+expander to 32): sends/returns, groups, master protection |
| `map23` | [warrior-audio-labs/map23](https://github.com/warrior-audio-labs/map23) | MIDI mapping module: 92 slots, learn-then-confirm, CC/Note/Bend/14-bit/NRPN |
| `TrackerSeq` | [warrior-audio-labs/TrackerSeq](https://github.com/warrior-audio-labs/TrackerSeq) | Tracker sequencer: 16 patterns x 4 tracks x 64 steps, focused-cell editing |
| `Warrmmie` | [warrior-audio-labs/Warrmmie](https://github.com/warrior-audio-labs/Warrmmie) | Stereo saturation/compressor output stage: three parallel paths, shared controls |
| `EffectsMission` | [warrior-audio-labs/EffectsMission](https://github.com/warrior-audio-labs/EffectsMission) | Multi-effects (3 slots, 18 types) plus 18 single-effect modules, full CV |
| `Quadwave` | [warrior-audio-labs/Quadwave](https://github.com/warrior-audio-labs/Quadwave) | Quad wavetable oscillator: 4 oscillators, morph/unison/chord, preset morph (tables not bundled) |
| `BlueStar600` | [warrior-audio-labs/BlueStar600](https://github.com/warrior-audio-labs/BlueStar600) | Full synth voice: dual oscillators, 5089 ladder filter, dual ADSRs, mod matrix, MIDI/CV |
| `Switch8` | [warrior-audio-labs/Switch8](https://github.com/warrior-audio-labs/Switch8) | Mono eight-way selector switch: sources/modulation, CV select, trigger advance, mute |
| `Tornado` | [warrior-audio-labs/Tornado](https://github.com/warrior-audio-labs/Tornado) | Stereo filter tracker: morphing multimode filters, 16 FX programs, 64-step sequencer, CV play |

| `QuadADSR` | [warrior-audio-labs/QuadADSR](https://github.com/warrior-audio-labs/QuadADSR) | Accessible four-channel ADSR envelope generator with per-stage CV control, attenuators and loop, for RackAccess. |
| `QuadLFO` | [warrior-audio-labs/QuadLFO](https://github.com/warrior-audio-labs/QuadLFO) | Accessible four-channel LFO with free and clock-synced rates, six waveforms, phase offset and bipolar/unipolar outputs for RackAccess. |
| `QuadFunctionGenerator` | [warrior-audio-labs/QuadFunctionGenerator](https://github.com/warrior-audio-labs/QuadFunctionGenerator) | Accessible four-channel function generator with AD, AHR, Cycle and Bipolar LFO modes, shaped Rise/Fall stages with CV, and End-of-Cycle outputs for RackAccess. |
| `QuadVCO` | [warrior-audio-labs/QuadVCO](https://github.com/warrior-audio-labs/QuadVCO) | Accessible four-oscillator VCO with per-oscillator waveform, tuning, FM, sync and pulse width, unison spread, and individual plus mix outputs for RackAccess. |
| `CovertAsset` | [warrior-audio-labs/CovertAsset](https://github.com/warrior-audio-labs/CovertAsset) | Accessible panel-only utility that copies parameter values between modules in the rack (clone, match by name, or single parameter), with undo history and spoken status, for RackAccess. |
| `AmazerQuad` | [warrior-audio-labs/AmazerQuad](https://github.com/warrior-audio-labs/AmazerQuad) | Accessible four-voice analog-style synthesizer with morphing oscillators, sub-oscillators, dual filters, overdrive, and deep per-voice modulation for RackAccess. |
| `AmazerQuadFX` | [warrior-audio-labs/AmazerQuadFX](https://github.com/warrior-audio-labs/AmazerQuadFX) | Accessible stereo multi-effects processor with ladder/multimode filters, overdrive, chorus, ping-pong delay, and reverb, with envelopes, LFOs, and assignable CV for RackAccess. |
| `FutureLights` | [warrior-audio-labs/FutureLights](https://github.com/warrior-audio-labs/FutureLights) | Accessible sixteen-layer matrix-loop sequencer with score, random, draw, bounce, push, and solo performance modes over sixteen switchable blocks, for RackAccess. |
| `ChipDreamSynth` | [warrior-audio-labs/ChipDreamSynth](https://github.com/warrior-audio-labs/ChipDreamSynth) | Accessible four-channel pocket sound hardware synthesizer with pulse, wave, and noise channels for RackAccess. |
| `ChipDreamGroove` | [warrior-audio-labs/ChipDreamGroove](https://github.com/warrior-audio-labs/ChipDreamGroove) | Accessible LSDJ-style instrument module with Pulse, Wave, and Noise instruments, drawn wave bank, and synth generator for RackAccess. |
| `ChipDreamSeq` | [warrior-audio-labs/ChipDreamSeq](https://github.com/warrior-audio-labs/ChipDreamSeq) | Accessible LSDJ-style chain and phrase tracker sequencer with tables, grooves, and commands for RackAccess. |
| `TropicTransformD` | [warrior-audio-labs/TropicTransformD](https://github.com/warrior-audio-labs/TropicTransformD) | Accessible real-time generative drum gate transformer with eight parts. |
| `TropicTransformM` | [warrior-audio-labs/TropicTransformM](https://github.com/warrior-audio-labs/TropicTransformM) | Accessible real-time generative melody and bass transformer with eight parts. |
| `TropicLoop` | [warrior-audio-labs/TropicLoop](https://github.com/warrior-audio-labs/TropicLoop) | Accessible note-event recorder, looper and transformer — captures sequencer CV/gate and MIDI performances into an 8-bar buffer and evolves them with transforms. |
| `WarriorAudioSamplers` | [warrior-audio-labs/WarriorAudioSamplers](https://github.com/warrior-audio-labs/WarriorAudioSamplers) | 8-slot drum sampler with per-slot triggers, pitch, and outputs. |
| `MantraRack` | [warrior-audio-labs/MantraRack](https://github.com/warrior-audio-labs/MantraRack) | Connects this rack to Mantra for describing and controlling modules by voice. |
| `SessionSwitch` | [warrior-audio-labs/SessionSwitch](https://github.com/warrior-audio-labs/SessionSwitch) | Accessible compact scene switcher: eight group pass-throughs switched by scenes with follow actions. |
| `GrooveTime` | [warrior-audio-labs/GrooveTime](https://github.com/warrior-audio-labs/GrooveTime) | Accessible BPM clock with three outputs, assignable rates, and groove templates. |

## For VoiceOver reviewers

Each plugin’s bundled README is the user-facing guide written for blind
screen-reader users: tab-order walkthroughs, spoken values for every control,
and CV behaviour. Start with the README in the plugin folder you are about to
patch.

## Companion tool: Rack Scanner

The audit tool used to check every plugin in this bundle for RackAccess
compatibility is published separately (different licence and audience) at
[warrior-audio-labs/RackScanner](https://github.com/warrior-audio-labs/RackScanner).
Plugin developers can run it on their own modules.

## Licence

Every plugin in the bundle is free software under the GNU General Public
License v3.0 or later; see the `LICENSE` file inside each plugin package.
