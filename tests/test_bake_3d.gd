extends AutoworkTest

func test_bake_navigation_region_3d():
	var region := NavigationRegion3D.new()
	add_child(region)
	var mesh := NavigationMesh.new()
	mesh.vertices = PackedVector3Array([Vector3(0, 0, 0), Vector3(2, 0, 0), Vector3(0, 0, 2)])
	mesh.add_polygon(PackedInt32Array([0, 1, 2]))
	region.navigation_mesh = mesh
	var err: int = NavimeshExporter.bake_node(region)
	assert_eq(err, OK, "bake_node 3D")
	assert_not_null(region.navigation_mesh)
	region.queue_free()
