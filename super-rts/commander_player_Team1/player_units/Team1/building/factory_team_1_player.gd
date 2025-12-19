extends StaticBody2D
@export var completed_building:bool
var building_ready=false

var root_scene_node=null
var player_master=null
func _process(delta: float) -> void:
	start_completed_building()
	commander_completed_building()
	
	
	construct_t1_tank()

func start_completed_building():
	if completed_building==true:
		if building_ready==false:
			root_scene_node.navigation_mesh_node.bake_navigation_polygon()
			building_ready=true
			


var building_step=0#建筑阶段
var building_lock=false#是否可以在此处安放建筑
func commander_completed_building():
	if completed_building==false:
		if building_step==0:
			$CollisionShape2D.disabled=true
			$Area2D/CollisionShape2D.disabled=false
			$Area2D/CollisionShape2D2.disabled=false
			
			$units_target/Area2D_t1_size/CollisionShape2D.disabled=true
			$units_target/Area2D_t3_size/CollisionShape2D.disabled=true
			
			$ScifiStructure04.visible=false
			$size_Polygon2D.visible=true
			
			if $Area2D.has_overlapping_bodies()||$Area2D.has_overlapping_areas():
				building_lock=true
			else:
				building_lock=false
			if building_lock==true:
				$size_Polygon2D.modulate=Color(1.0, 0.0, 0.0, 1.0)
			else:
				$size_Polygon2D.modulate=Color(0.0, 1.0, 0.0, 1.0)
				if Input.is_action_just_pressed("select_mouse_left"):
					if player_master.mouse_on_ui==false:
						building_step=1
						
						player_master.building_state=false
						player_master.constructor_building_ui_progressbar4.value=0
						player_master.use_building.factory_progress_bar=0
						player_master.use_building.factory_pause=false
						player_master.use_building.stop_construct_factory()
						
			self.position=get_global_mouse_position()
		if building_step==1:
			if building_ready==false:
				$CollisionShape2D.disabled=false
				$Area2D/CollisionShape2D.disabled=false
				$ScifiStructure04.visible=true
				$size_Polygon2D.visible=false
				
				$units_target/Area2D_t1_size/CollisionShape2D.disabled=false
				$units_target/Area2D_t3_size/CollisionShape2D.disabled=false
				
				root_scene_node.navigation_mesh_node.bake_navigation_polygon()
				$Area2D/CollisionShape2D2.disabled=true
				building_ready=true


var building_type="constructor_vehicle"
var building_constructing=false



var t1_tank_construction_num=0#建造数
var t1_tank_pause=false#暂停建造
var t1_tank_progress_bar=0#建造进程
var t1_tank_speed=15#建造速度
func start_construct_t1_tank():
	t1_tank_construction_num+=1
func construct_t1_tank():
	if t1_tank_construction_num>0:
		if t1_tank_pause==false:
			t1_tank_progress_bar+=get_physics_process_delta_time()*t1_tank_speed
			if t1_tank_progress_bar>=100:
				t1_tank_instance(0)
	else:
		t1_tank_progress_bar=0
		t1_tank_pause=false

func t1_tank_instance(lock):
	if lock==0:
		if $units_target/Area2D_t1_size.has_overlapping_areas()==false:
			#var t1_tank_scene=preload("res://commander_player_Team1/player_units/Team1/Vehicle/tank_t_1_team_1_player.tscn")
			var t1_tank_scene=preload("res://commander_player_Team1/player_units/Team1/Vehicle/tank_area_t_1_team_1_player.tscn")
			var tts1=t1_tank_scene.instantiate()
			tts1.position=$units_target/Area2D_t1_size.global_position
			$"../../team1/units".add_child(tts1)
			stop_construct_t1_tank()
			t1_tank_progress_bar=0
			
			
			var spiral_factory=preload("res://spiral/spiral_factory.tscn")
			var sf=spiral_factory.instantiate()
			sf.the_unit=tts1
			sf.col_add_radius=tts1.unit_radius
			add_child(sf)
			lock=1
			return

func stop_construct_t1_tank():
	if t1_tank_construction_num>0:
		t1_tank_construction_num-=1
		return


func _physics_process(delta: float) -> void:
	push_t1_units()

func push_t1_units():
	
	if $Area2D.has_overlapping_areas()==true:
		for u1 in $Area2D.get_overlapping_areas():
			if u1.has_method("push_move"):
				u1.push_move((u1.get_global_transform().origin-self.get_global_transform().origin).normalized(),80)
					
	if $units_target/Area2D_t1_size.has_overlapping_areas()==true:
		if t1_tank_progress_bar>=100:
			for u1 in $units_target/Area2D_t1_size.get_overlapping_areas():
				if u1.has_method("push_move"):
					u1.push_move((u1.get_global_transform().origin-self.get_global_transform().origin).normalized(),80)
