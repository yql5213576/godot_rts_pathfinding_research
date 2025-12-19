extends Node2D

var speed_dis=11.25
var col_add_radius=60
var i=0
var spiral_size=preload("res://spiral/spiral-set/spiral.tres")

func  _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	#if Input.is_action_just_pressed("test"):
		#spiral_size.radius+=60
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
	var m=preload("res://spiral/spiral-set/maker.tscn")
	var maker=m.instantiate()
	maker.position=$handle/collision_point.global_position
	maker.scale=Vector2(spiral_size.radius,spiral_size.radius)
	$".".add_child(maker)
	i+=1
	print(i)
