extends AutoworkTest

func test_bake_navigation_region_2d():
	var region := NavigationRegion2D.new()
	add_child(region)
	var poly := NavigationPolygon.new()
	poly.vertices = PackedVector2Array([Vector2(0, 0), Vector2(40, 0), Vector2(0, 40)])
	poly.add_polygon(PackedInt32Array([0, 1, 2]))
	region.navigation_polygon = poly
	var err: int = NavimeshExporter.bake_node(region)
	assert_eq(err, OK, "bake_node 2D")
	assert_not_null(region.navigation_polygon)
	region.queue_free()
