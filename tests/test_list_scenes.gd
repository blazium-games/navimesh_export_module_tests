extends AutoworkTest

func test_list_both_includes_2d_3d_and_mixed():
	var scenes: PackedStringArray = NavimeshExporter.list_scenes("res://scenes/", NavimeshExporter.DIMENSION_BOTH)
	assert_true("res://scenes/level_2d.tscn" in scenes)
	assert_true("res://scenes/level_3d.tscn" in scenes)
	assert_true("res://scenes/level_mixed.tscn" in scenes)
	assert_false("res://scenes/level_empty.tscn" in scenes)

func test_list_2d_filter():
	var scenes: PackedStringArray = NavimeshExporter.list_scenes("res://scenes/", NavimeshExporter.DIMENSION_2D)
	assert_true("res://scenes/level_2d.tscn" in scenes)
	assert_true("res://scenes/level_mixed.tscn" in scenes)
	assert_false("res://scenes/level_3d.tscn" in scenes)
	assert_false("res://scenes/level_empty.tscn" in scenes)

func test_list_3d_filter():
	var scenes: PackedStringArray = NavimeshExporter.list_scenes("res://scenes/", NavimeshExporter.DIMENSION_3D)
	assert_true("res://scenes/level_3d.tscn" in scenes)
	assert_true("res://scenes/level_mixed.tscn" in scenes)
	assert_false("res://scenes/level_2d.tscn" in scenes)
	assert_false("res://scenes/level_empty.tscn" in scenes)
