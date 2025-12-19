extends Node2D


func _physics_process(delta: float) -> void:
	$Area2D.position=get_local_mouse_position()
	$RayCast2D.position=get_local_mouse_position()
	$RayCast2D2.position=get_local_mouse_position()
	$RayCast2D3.position=get_local_mouse_position()
	$RayCast2D4.position=get_local_mouse_position()
	
	if $Area2D.has_overlapping_areas():
		for i in $Area2D.get_overlapping_areas():
			if i.has_method("push_self"):
				i.push_self($Area2D.global_position)
	
	if $RayCast2D.is_colliding():
		if $RayCast2D.get_collider().has_method("push_self_ray"):
			$RayCast2D.get_collider().push_self_ray($RayCast2D.get_collision_point())
			pass
	if $RayCast2D2.is_colliding():
		if $RayCast2D2.get_collider().has_method("push_self_ray"):
			$RayCast2D2.get_collider().push_self_ray($RayCast2D2.get_collision_point())
			pass
	
	if $RayCast2D3.is_colliding():
		if $RayCast2D3.get_collider().has_method("push_self_ray"):
			$RayCast2D3.get_collider().push_self_ray($RayCast2D3.get_collision_point())
			pass
	if $RayCast2D4.is_colliding():
		if $RayCast2D4.get_collider().has_method("push_self_ray"):
			$RayCast2D4.get_collider().push_self_ray($RayCast2D4.get_collision_point())
			pass
