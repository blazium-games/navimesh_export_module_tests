extends AutoworkTest

const OUT_DIR := "user://navimesh_export_tests/script_api/"

func _make_region_3d() -> NavigationRegion3D:
	var region := NavigationRegion3D.new()
	var mesh := NavigationMesh.new()
	mesh.vertices = PackedVector3Array([Vector3(0, 0, 0), Vector3(3, 0, 0), Vector3(0, 0, 3)])
	mesh.add_polygon(PackedInt32Array([0, 1, 2]))
	region.navigation_mesh = mesh
	return region

func _make_region_2d() -> NavigationRegion2D:
	var region := NavigationRegion2D.new()
	var poly := NavigationPolygon.new()
	poly.vertices = PackedVector2Array([Vector2(0, 0), Vector2(16, 0), Vector2(0, 16)])
	poly.add_polygon(PackedInt32Array([0, 1, 2]))
	region.navigation_polygon = poly
	return region

func test_collect_from_node_3d():
	var region := _make_region_3d()
	add_child(region)
	var payload: Dictionary = NavimeshExporter.collect_from_node(region, NavimeshExporter.DIMENSION_3D)
	assert_eq(String(payload.get("format", "")), "blazium.navimesh")
	var regions: Array = payload.get("regions", [])
	assert_eq(regions.size(), 1)
	assert_eq(String(regions[0]["dimension"]), "3d")
	assert_eq(Array(regions[0]["vertices"]).size(), 3)
	assert_eq(Array(regions[0]["polygons"]).size(), 1)
	region.queue_free()

func test_collect_from_node_2d():
	var region := _make_region_2d()
	add_child(region)
	var payload: Dictionary = NavimeshExporter.collect_from_node(region, NavimeshExporter.DIMENSION_2D)
	var regions: Array = payload.get("regions", [])
	assert_eq(regions.size(), 1)
	assert_eq(String(regions[0]["dimension"]), "2d")
	assert_eq(Array(regions[0]["vertices"][0]).size(), 2)
	region.queue_free()

func test_export_node_writes_files():
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_DIR))
	var region := _make_region_3d()
	add_child(region)
	var base := OUT_DIR.path_join("script_api_region")
	var err: int = NavimeshExporter.export_node(region, base, NavimeshExporter.FORMAT_BOTH)
	assert_eq(err, OK)
	assert_file_exists(base + ".nav.json")
	assert_file_exists(base + ".nav.bin")
	region.queue_free()

func test_bake_node_rejects_plain_node():
	var node := Node.new()
	add_child(node)
	var err: int = NavimeshExporter.bake_node(node)
	assert_ne(err, OK)
	node.queue_free()
