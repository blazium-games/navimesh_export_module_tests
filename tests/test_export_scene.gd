extends AutoworkTest

const OUT_DIR := "user://navimesh_export_tests/scene/"

func _before_each():
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_DIR))

func test_export_3d_scene_writes_json_and_bin():
	var result: Dictionary = NavimeshExporter.export_scene("res://scenes/level_3d.tscn", OUT_DIR, NavimeshExporter.FORMAT_BOTH, NavimeshExporter.DIMENSION_3D)
	assert_true(bool(result.get("ok", false)), "export_scene 3D ok")
	assert_false(bool(result.get("skipped", false)), "3D scene not skipped")
	var json_path := OUT_DIR.path_join("level_3d.nav.json")
	var bin_path := OUT_DIR.path_join("level_3d.nav.bin")
	assert_file_exists(json_path)
	assert_file_exists(bin_path)
	var payload = JSON.parse_string(FileAccess.get_file_as_string(json_path))
	assert_eq(typeof(payload), TYPE_DICTIONARY)
	assert_eq(String(payload["format"]), "blazium.navimesh")
	assert_eq(int(payload["version"]), 1)
	assert_true(payload.has("source"))
	assert_true(payload.has("maps"))
	assert_true(payload.has("regions"))
	assert_true(payload.has("links"))
	assert_true(payload.has("obstacles"))
	var maps: Dictionary = payload["maps"]
	assert_eq(String(maps["3d"]["coordinate_system"]), "godot_y_up")
	var regions: Array = payload["regions"]
	assert_eq(regions.size(), 1)
	assert_eq(String(regions[0]["dimension"]), "3d")
	assert_true(regions[0].has("vertices"))
	assert_true(regions[0].has("polygons"))

func test_export_2d_scene_schema():
	var result: Dictionary = NavimeshExporter.export_scene("res://scenes/level_2d.tscn", OUT_DIR, NavimeshExporter.FORMAT_JSON, NavimeshExporter.DIMENSION_2D)
	assert_true(bool(result.get("ok", false)), "export_scene 2D ok")
	var json_path := OUT_DIR.path_join("level_2d.nav.json")
	assert_file_exists(json_path)
	var payload = JSON.parse_string(FileAccess.get_file_as_string(json_path))
	assert_eq(String(payload["maps"]["2d"]["coordinate_system"]), "godot_y_down")
	var regions: Array = payload["regions"]
	assert_eq(regions.size(), 1)
	assert_eq(String(regions[0]["dimension"]), "2d")
	var verts: Array = regions[0]["vertices"]
	assert_gt(verts.size(), 0)
	assert_eq(Array(verts[0]).size(), 2)

func test_empty_scene_is_skipped():
	var result: Dictionary = NavimeshExporter.export_scene("res://scenes/level_empty.tscn", OUT_DIR)
	assert_true(bool(result.get("ok", false)))
	assert_true(bool(result.get("skipped", false)))
