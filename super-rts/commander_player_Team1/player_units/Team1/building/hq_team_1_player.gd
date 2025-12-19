extends StaticBody2D
@export var completed_building:bool
var building_ready=false
var user_player=null
@onready var root_scene_node=$"../../.."
func _process(delta: float) -> void:
	start_completed_building()
	construct_factory()

func start_completed_building():
	if completed_building==true:
		if building_ready==false:
			root_scene_node.navigation_mesh_node.bake_navigation_polygon()
			building_ready=true




var building_type="constructor_building"
var building_constructing=false




var factory_constructing=false
var factory_pause=false
var factory_progress_bar=0
var factory_speed=15
func start_construct_factory():
	building_constructing=true
	factory_constructing=true
func construct_factory():
	if factory_constructing==true:
		if factory_pause==false:
			factory_progress_bar+=get_physics_process_delta_time()*factory_speed
	
func stop_construct_factory():
	building_constructing=false
	factory_constructing=false

func _physics_process(delta: float) -> void:
	push_t1_units()

func push_t1_units():
	
	if $Area2D.has_overlapping_areas()==true:
		for u1 in $Area2D.get_overlapping_areas():
			if u1.has_method("push_move"):
				u1.push_move((u1.get_global_transform().origin-self.get_global_transform().origin).normalized(),80)
