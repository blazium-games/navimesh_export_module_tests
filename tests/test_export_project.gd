extends AutoworkTest

const OUT_INDIVIDUAL := "user://navimesh_export_tests/project_individual/"
const OUT_COMBINED := "user://navimesh_export_tests/project_combined/"

func test_individual_exports_and_skips_empty():
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_INDIVIDUAL))
	var result: Dictionary = NavimeshExporter.export_project(
		"res://scenes/",
		OUT_INDIVIDUAL,
		NavimeshExporter.MODE_INDIVIDUAL,
		NavimeshExporter.FORMAT_BOTH,
		NavimeshExporter.DIMENSION_BOTH
	)
	assert_true(bool(result.get("ok", false)), "export_project individual ok")
	var exported: Array = result.get("exported", [])
	var skipped: Array = result.get("skipped", [])
	assert_eq(exported.size(), 3, "2d, 3d, and mixed exported")
	assert_eq(skipped.size(), 1, "empty scene skipped")
	assert_file_exists(OUT_INDIVIDUAL.path_join("level_3d.nav.json"))
	assert_file_exists(OUT_INDIVIDUAL.path_join("level_3d.nav.bin"))
	assert_file_exists(OUT_INDIVIDUAL.path_join("level_2d.nav.json"))
	assert_file_exists(OUT_INDIVIDUAL.path_join("level_mixed.nav.json"))
	assert_file_does_not_exist(OUT_INDIVIDUAL.path_join("level_empty.nav.json"))

func test_combined_writes_bundle():
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_COMBINED))
	var result: Dictionary = NavimeshExporter.export_project(
		"res://scenes/",
		OUT_COMBINED,
		NavimeshExporter.MODE_COMBINED,
		NavimeshExporter.FORMAT_BOTH,
		NavimeshExporter.DIMENSION_BOTH
	)
	assert_true(bool(result.get("ok", false)), "export_project combined ok")
	var bundle_json := OUT_COMBINED.path_join("navimesh_bundle.nav.json")
	var bundle_bin := OUT_COMBINED.path_join("navimesh_bundle.nav.bin")
	assert_file_exists(bundle_json)
	assert_file_exists(bundle_bin)
	var payload = JSON.parse_string(FileAccess.get_file_as_string(bundle_json))
	assert_eq(String(payload["format"]), "blazium.navimesh.bundle")
	var levels: Array = payload.get("levels", [])
	assert_eq(levels.size(), 3)
