extends AutoworkTest

func test_classdb_and_engine_singleton():
	assert_true(ClassDB.class_exists("NavimeshExporter"), "NavimeshExporter is registered")
	assert_true(Engine.has_singleton("NavimeshExporter"), "Engine singleton is available")
	var exporter = Engine.get_singleton("NavimeshExporter")
	assert_not_null(exporter, "singleton instance")
	assert_true(exporter.has_method("bake_node"))
	assert_true(exporter.has_method("export_scene"))
	assert_true(exporter.has_method("export_project"))
	assert_true(exporter.has_method("list_scenes"))
	assert_true(exporter.has_method("collect_from_node"))
	assert_eq(NavimeshExporter.DIMENSION_2D, 0)
	assert_eq(NavimeshExporter.DIMENSION_3D, 1)
	assert_eq(NavimeshExporter.DIMENSION_BOTH, 2)
	assert_eq(NavimeshExporter.FORMAT_BOTH, 2)
	assert_eq(NavimeshExporter.MODE_COMBINED, 1)
