extends Node2D
var speed_dis=3.75
var col_add_radius=60
var spiral_size=preload("res://spiral/spiral_factory.tscn")
var the_unit=null
func _physics_process(delta: float) -> void:
	if $handle.rotation_degrees>=360:
		$handle/collision_point.position.y+=col_add_radius
		$handle.rotation_degrees=0
		speed_dis=speed_dis/1.2
		
	else:
		if $handle/collision_point.has_overlapping_areas()==false:
			command_order()
			$handle.rotation_degrees+=speed_dis
		if $handle/collision_point.has_overlapping_areas()==true:
			$handle.rotation_degrees+=speed_dis


func command_order():
	the_unit.agent_node.target_position=$handle/collision_point.global_position
	queue_free()
