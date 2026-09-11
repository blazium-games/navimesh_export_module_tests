# Navimesh Export Module Tests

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
