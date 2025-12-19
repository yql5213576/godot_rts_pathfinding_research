extends Node2D
var speed_dis=11.25
var col_add_radius=60
var unit_i=1
var unit_list=[]
var spiral_size=preload("res://spiral/spiral_land_units.tres")
var root_node=null
func  _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	#if Input.is_action_just_pressed("test"):
		#spiral_size.radius+=60
	if $handle.rotation_degrees>360:
		$handle/collision_point.position.y+=col_add_radius
		$handle.rotation_degrees=0
		speed_dis=speed_dis/1.2
		
	else:
		if $handle/collision_point.has_overlapping_areas()==false:
			command_order()
			$handle.rotation_degrees+=speed_dis
		if $handle/collision_point.has_overlapping_areas()==true:
			$handle.rotation_degrees+=speed_dis

var maker_list=[]
func command_order():
	if unit_i<=unit_list.size():
		var m=preload("res://spiral/marker_land_units.tscn")
		var maker=m.instantiate()
		maker.position=$handle/collision_point.global_position
		maker.scale=Vector2(spiral_size.radius,spiral_size.radius)
		root_node.add_child(maker)
		maker_list.append(maker)
		unit_list[unit_i-1].agent_node.target_position=maker.global_position
		unit_i+=1
	else:
		queue_free()
		if maker_list.size()>0:
			for m in maker_list:
				m.queue_free()
