extends Area2D


var vehicle_type="t1-tank"
@onready var avoid_area_node=self
@onready var avoid_ray_node=$body_handle/RayCast2D
@onready var agent_node=$NavigationAgent2D
@onready var barrel_node=$barrel
@onready var barrel_handle=$barrel_handle
@onready var body_node=$body
@onready var body_handle=$body_handle
var unit_radius=13
var back_target_distance=999999999999

var area_col=[]
var speed=80
#var push_speed=20
var left_basis=Vector2()
var right_basis=Vector2()
var forward_basis=Vector2()
var back_basis=Vector2()
var velocity=Vector2()

func _ready():
	agent_node.velocity_computed.connect(Callable(_on_navigation_agent_2d_velocity_computed))
	agent_node.target_position=self.global_position
	pass
func _physics_process(delta):
	avoid_push()
	moving()
	idle_state()

var movement_delta: float
func moving():
	if agent_node.is_navigation_finished():
		return
	else:
		agent_node.target_position=agent_node.target_position
		
	movement_delta = speed * get_physics_process_delta_time()
	
	var current_agent_position=global_position
	var next_path_position=agent_node.get_next_path_position()
	var new_velocity=(next_path_position-current_agent_position).normalized()*movement_delta
	
	if agent_node.avoidance_enabled:
		agent_node.set_velocity(new_velocity)
	else:
		_on_navigation_agent_2d_velocity_computed(new_velocity)
		
	barrel_handle.look_at(agent_node.get_next_path_position())
	barrel_node.rotation_degrees=Vector2(barrel_node.rotation_degrees,0).lerp(Vector2(barrel_handle.rotation_degrees,0),0.3).x
	body_handle.look_at(agent_node.get_next_path_position())
	body_node.rotation_degrees=Vector2(body_node.rotation_degrees,0).lerp(Vector2(body_handle.rotation_degrees,0),0.3).x
	
	left_basis=($body/l.global_position-self.global_position).normalized()
	right_basis=($body/r.global_position-self.global_position).normalized()
	forward_basis=($body/f.global_position-$body/f.global_position).normalized()
	back_basis=($body/b.global_position-$body/b.global_position).normalized()

func idle_state():
	if agent_node.is_navigation_finished():
		if self.global_position.distance_to(agent_node.target_position)>back_target_distance:
			if avoid_area_node.get_overlapping_areas().size()<=1:
				agent_node.target_position=agent_node.target_position


func avoid_push():
	area_col=avoid_area_node.get_overlapping_areas()
	if avoid_area_node.has_overlapping_areas():
		for a in range(area_col.size()):
			if area_col[a]!=self&&area_col[a].get_collision_layer_value(32):
				
				if agent_node.is_navigation_finished()==false:
					var forward_dir=self.global_position.direction_to(agent_node.get_next_path_position())
					if self.global_position.direction_to(area_col[a].get_global_transform().origin).angle_to(forward_dir)>0:#left
						area_col[a].push_move(left_basis,20)
					else:
						area_col[a].push_move(right_basis,20)
				area_col[a].push_move((area_col[a].get_global_transform().origin-self.get_global_transform().origin).normalized(),20)
func push_move(push_vec,push_speed):
	velocity=(push_vec)*push_speed
	translate(velocity*get_physics_process_delta_time())

func forcefully_attack_enemy(enemy):#点击敌人攻击--强攻某敌人
	pass


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	global_position = global_position.move_toward(global_position + safe_velocity, movement_delta)
