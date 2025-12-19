extends StaticBody2D
var building_ready=false
@onready var root_scene_node=$"../../.."
func _process(delta: float) -> void:
	if building_ready==false:
		root_scene_node.navigation_mesh_node.bake_navigation_polygon()
		building_ready=true

func _physics_process(delta: float) -> void:
	push_t1_units()

func push_t1_units():
	
	if $Area2D.has_overlapping_areas()==true:
		for u1 in $Area2D.get_overlapping_areas():
			if u1.has_method("push_move"):
				u1.push_move((u1.get_global_transform().origin-self.get_global_transform().origin).normalized(),80)
