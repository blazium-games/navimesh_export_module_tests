# Navimesh Export Module Tests

<p align="center"><img src=".github/readme/card.png" width="100%" alt="Navmesh Export module tests for Blazium Engine"></p>

**Navmesh Export:** Bakes 2D and 3D navigation meshes and exports them for game servers written outside the engine.

Main classes: `NavimeshExporter`, `NavimeshExportTools`.

## Watch it run

<a href="https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-navimesh-export-walkthrough.mp4"><img src=".github/readme/results.png" width="100%" alt="The Navmesh Export tests running on Blazium 0.9.83"></a>

Recorded on 2026-12-19 with the released Blazium 0.9.83 editor for Windows (Godot 4.8 line): **15 tests, 80 checks, none failing.** [Watch the walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-navimesh-export-walkthrough.mp4) (28 s). It shows the test files, the code of one test and the real run, with nothing typed by hand.

Run the same tests yourself from this folder. The [Blazium CLI](https://blazium.app/download/cli) downloads the exact editor version and gives you its path, so you test on the same build as the recording:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --editor --path . -s run_tests.gd
```

In PowerShell:

```powershell
blazium-cli install 0.9.83
& (blazium-cli editors path 0.9.83) --headless --editor --path . -s run_tests.gd
```

To try another build, install it by version number (`blazium-cli install <version>`) and pass that number to `editors path`. `blazium-cli editors` lists what you have installed.

`--editor` is needed because the module registers editor-only classes.

A test suite and example project for the **navimesh_export** module built for the Blazium Engine.

## Features

- Fully integrated with the native C++ **Autowork** testing framework.
- Executes tests in headless editor mode (the exporter is an editor singleton).
- Fixture scenes for 2D, 3D, mixed, and empty navigation.

## Running Tests

The singleton is registered at editor init, so pass `--editor`:

```bash
blazium --headless --editor --path navimesh_export_module_tests -s run_tests.gd
```

## CLI smoke

```bash
blazium --headless --path navimesh_export_module_tests --export-navmesh --export-navmesh-output res://.navimesh_export/
```

`--export-navmesh` enables the editor so the exporter can bake and write `.nav.json` plus `.nav.bin`.

## Topics

`autowork` `blazium` `cpp` `godot` `navimesh` `testing`
