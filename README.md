# Battlestation

<!-- OWNER DESCRIPTION TEXT GOES HERE: the module owner will type/paste the
     description of what Battlestation is. The agent replaces this comment block
     with that verbatim text. Everything below is written by the agent. -->

_Placeholder — bundle description to be supplied by the owner._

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

## For VoiceOver reviewers

Each plugin’s bundled README is the user-facing guide written for blind
screen-reader users: tab-order walkthroughs, spoken values for every control,
and CV behaviour. Start with the README in the plugin folder you are about to
patch.

## Licence

Every plugin in the bundle is free software under the GNU General Public
License v3.0 or later; see the `LICENSE` file inside each plugin package.
