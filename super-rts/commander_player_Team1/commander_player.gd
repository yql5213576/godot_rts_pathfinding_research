extends Node2D

var can_point=true
var can_selection=true

var use_building=null
@onready var root_node=$"../.."

func _ready() -> void:
	$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building.visible=false
	$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle.visible=false


func _physics_process(delta: float) -> void:
	camera_moving()#相机移动
	mouse_point()#鼠标点击
	mouse_selection()#鼠标框选
	mouse_caccel()#右键取消
	set_building_ui()
	
	
	factory_ui_control()
	t1_tank_ui_control()

#移动玩家视角
@onready var screen_size=self.get_viewport().size
var move_speed=20
func camera_moving():
	var mouse_pos=get_viewport().get_mouse_position()
	if polygon_size<selection_polygon_size:
		if mouse_pos.x>screen_size.x-10:
			self.position.x+=move_speed
		if mouse_pos.x<10:
			self.position.x-=move_speed
		if mouse_pos.y>screen_size.y-10:
			self.position.y+=move_speed
		if mouse_pos.y<10:
			self.position.y-=move_speed

	self.position.x=clamp(self.position.x,-192.0,root_node.width)
	self.position.y=clamp(self.position.y,-192.0,root_node.height)

@onready var point_area_node=$mouse_point/Point
func mouse_point():
	point_area_node.position=get_local_mouse_position()
	if polygon_size<selection_polygon_size:#确保矩形框大小是小的
		if Input.is_action_just_released("select_mouse_left"):
			if mouse_on_ui==false:#确保鼠标不在ui上
				if point_area_node.has_overlapping_bodies():
					if point_area_node.get_overlapping_bodies()[0].get_collision_layer_value(29):
						print("building")
						use_building_func(point_area_node.get_overlapping_bodies()[0])
						
				if point_area_node.has_overlapping_areas():
					if point_area_node.get_overlapping_areas()[0].get_collision_layer_value(32):
						print("vehicle")
						var units_into=[point_area_node.get_overlapping_areas()[0]]
						use_vehicle_func(units_into)
				else:
					if using_units.size()>0:
						print("units_moving_order"," ",using_units)
						units_moving_order(0)


var mouse_points=[]
@onready var selection_area_node=$mouse_point/Selection
@onready var polygon_color_node=$mouse_point/Selection/Polygon2D
var polygon_size=0
var selection_polygon_size=30
@onready var polygon_collision_node=$mouse_point/Selection/CollisionPolygon2D
func mouse_selection():
	if polygon_color_node.polygon.size()==4:
		polygon_size=polygon_color_node.polygon[2].distance_to(polygon_color_node.polygon[0])
		#获取矩形的大小来判断框选和点击
	else:
		polygon_size=0
		
		
	if Input.is_action_pressed("select_mouse_left"):
		if mouse_on_ui==false:#确保鼠标不在ui上
			mouse_points.append(get_local_mouse_position())
		#获取鼠标位置来画矩形
	else:
		mouse_points=[]

		

	if mouse_points.size()>0:
		#画为玩家显示的颜色矩形
		polygon_color_node.polygon[0]=mouse_points[0]
		polygon_color_node.polygon[1]=Vector2(mouse_points[mouse_points.size()-1].x,mouse_points[0].y)
		polygon_color_node.polygon[3]=Vector2(mouse_points[0].x,mouse_points[mouse_points.size()-1].y)
		polygon_color_node.polygon[2]=mouse_points[mouse_points.size()-1]

		
	if polygon_size>=selection_polygon_size:#确保矩形框大小合适就是框选操作
		polygon_collision_node.polygon=polygon_color_node.polygon
		if selection_area_node.has_overlapping_areas()&&polygon_collision_node.polygon.size()>0:#如果碰到单位，并且碰撞矩形有效
			if mouse_points.size()==0:
				print(selection_area_node.get_overlapping_areas())
				#框选命令下达
				clear_units()
				clear_building()
				use_vehicle_func(selection_area_node.get_overlapping_areas())
				#框选命令下达
				
				
				#清空矩形
				polygon_color_node.polygon[0]=Vector2(0,0)
				polygon_color_node.polygon[1]=Vector2(0,0)
				polygon_color_node.polygon[2]=Vector2(0,0)
				polygon_color_node.polygon[3]=Vector2(0,0)
				polygon_collision_node.polygon=[]
				#清空矩形
		else:
			if mouse_points.size()==0:
				#清空矩形
				polygon_color_node.polygon[0]=Vector2(0,0)
				polygon_color_node.polygon[1]=Vector2(0,0)
				polygon_color_node.polygon[2]=Vector2(0,0)
				polygon_color_node.polygon[3]=Vector2(0,0)
				polygon_collision_node.polygon=[]
				#清空矩形
	else:
		if mouse_points.size()==0:
			#清空矩形
			polygon_color_node.polygon[0]=Vector2(0,0)
			polygon_color_node.polygon[1]=Vector2(0,0)
			polygon_color_node.polygon[2]=Vector2(0,0)
			polygon_color_node.polygon[3]=Vector2(0,0)
		polygon_collision_node.polygon=[]
		#清空矩形

func mouse_caccel():
	if mouse_on_ui==false:
		if Input.is_action_just_pressed("select_mouse_right"):
			clear_building()
			clear_units()

func use_building_func(building):
	if building_state==false:
		clear_building()
		clear_units()
		use_building=building
	

var using_units=[]
func use_vehicle_func(units_into):
	if building_state==false:
		clear_building()
		clear_units()
		using_units=units_into


func units_moving_order(lock):
	if lock==0:
		var spiral_land_unit=preload("res://spiral/spiral_land_units.tscn")
		var slu=spiral_land_unit.instantiate()
		slu.position=get_global_mouse_position()
		slu.root_node=root_node
		slu.unit_list=using_units
		root_node.add_child(slu)
		lock=1
	
	

func clear_building():
	use_building=null
func clear_units():
	using_units=[]

func set_building_ui():
	if use_building!=null:
		$CanvasLayer/PanelContainer.visible=true
		if "building_type" in use_building: 
			if use_building.building_type=="constructor_building":
					constructor_building_type.visible=true
					constructor_vehicle_type.visible=false
			elif use_building.building_type=="constructor_vehicle":
					constructor_building_type.visible=false
					constructor_vehicle_type.visible=true
	else:
		$CanvasLayer/PanelContainer.visible=false
		
		

var mouse_on_ui=false
func _on_panel_container_mouse_entered() -> void:
	mouse_on_ui=true


func _on_panel_container_mouse_exited() -> void:
	mouse_on_ui=false
#-----------------------------------building_type-------------------------------------
@onready var constructor_building_type=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building
@onready var constructor_vehicle_type=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle

@onready var constructor_building_ui_icons1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit1
@onready var constructor_building_ui_icons2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit2
@onready var constructor_building_ui_icons3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit1
@onready var constructor_building_ui_icons4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit2#factory
@onready var constructor_building_ui_icons5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit1
@onready var constructor_building_ui_icons6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit2
@onready var constructor_building_ui_icons7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit1
@onready var constructor_building_ui_icons8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit2

@onready var constructor_building_ui_progressbar1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit1/ProgressBar1
@onready var constructor_building_ui_progressbar2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit2/ProgressBar2
@onready var constructor_building_ui_progressbar3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit1/ProgressBar1
@onready var constructor_building_ui_progressbar4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit2/ProgressBar2#factory
@onready var constructor_building_ui_progressbar5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit1/ProgressBar1
@onready var constructor_building_ui_progressbar6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit2/ProgressBar2
@onready var constructor_building_ui_progressbar7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit1/ProgressBar1
@onready var constructor_building_ui_progressbar8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit2/ProgressBar2

@onready var constructor_building_ui_ready_label1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit1/ProgressBar1/ready_text
@onready var constructor_building_ui_ready_label2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit1/Unit2/ProgressBar2/ready_text
@onready var constructor_building_ui_ready_label3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit1/ProgressBar1/ready_text
@onready var constructor_building_ui_ready_label4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit2/Unit2/ProgressBar2/ready_text#factory
@onready var constructor_building_ui_ready_label5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit1/ProgressBar1/ready_text
@onready var constructor_building_ui_ready_label6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit3/Unit2/ProgressBar2/ready_text
@onready var constructor_building_ui_ready_label7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit1/ProgressBar1/ready_text
@onready var constructor_building_ui_ready_label8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_building/VBoxContainer/HBoxContainer_unit4/Unit2/ProgressBar2/ready_text

var building_state=false#玩家正在放建筑物时的状态

func _on_factory_gui_input(event: InputEvent) -> void:
	if mouse_on_ui==true:
		if event is InputEventMouseButton and event.pressed:
			match event.button_index:
				MOUSE_BUTTON_LEFT:
					if building_state==false:
						if use_building!=null:
							if use_building.building_type=="constructor_building":
								if use_building.factory_pause==false:
									use_building.start_construct_factory()
								else:
									use_building.factory_pause=false
									
								if constructor_building_ui_progressbar4.value>=100:
									if constructor_building_ui_ready_label4.visible==true:
										building_state=true
										factory_instance(0)
							
				MOUSE_BUTTON_RIGHT:
					if building_state==false:
						if use_building!=null:
							if use_building.building_type=="constructor_building":
								if use_building.factory_pause==true:
									
									constructor_building_ui_progressbar4.value=0
									use_building.factory_progress_bar=0
									use_building.factory_pause=false
									use_building.stop_construct_factory()
								else:
									if constructor_building_ui_ready_label4.visible==true:
										constructor_building_ui_progressbar4.value=0
										use_building.factory_progress_bar=0
										use_building.factory_pause=false
										use_building.stop_construct_factory()
									else:
										use_building.factory_pause=true

func factory_instance(lock):
	if lock==0:
		var factory_player_scene=preload("res://commander_player_Team1/player_units/Team1/building/factory_team_1_player.tscn")
		var fps=factory_player_scene.instantiate()
		fps.root_scene_node=root_node
		fps.player_master=self
		root_node.navigation_mesh_node.add_child(fps)
		lock=1
	

func factory_ui_control():
	if use_building!=null:
		if use_building.building_type=="constructor_building":
			constructor_building_ui_progressbar4.value=use_building.factory_progress_bar
			if constructor_building_ui_progressbar4.value>=100:
				constructor_building_ui_ready_label4.visible=true
			else:
				constructor_building_ui_ready_label4.visible=false

func _on_factory_mouse_entered() -> void:
	pass # Replace with function body.


func _on_factory_mouse_exited() -> void:
	pass # Replace with function body.

#-----------------------------------building_type-------------------------------------


#-----------------------------------vehicle_type-------------------------------------
@onready var constructor_vehicle_ui_icons1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit1#t1-tank
@onready var constructor_vehicle_ui_icons2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit2
@onready var constructor_vehicle_ui_icons3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit1
@onready var constructor_vehicle_ui_icons4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit2
@onready var constructor_vehicle_ui_icons5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit1
@onready var constructor_vehicle_ui_icons6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit2
@onready var constructor_vehicle_ui_icons7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit1
@onready var constructor_vehicle_ui_icons8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit2

@onready var constructor_vehicle_ui_progressbar1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit1/ProgressBar1#t1-tank
@onready var constructor_vehicle_ui_progressbar2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit2/ProgressBar2
@onready var constructor_vehicle_ui_progressbar3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit1/ProgressBar1
@onready var constructor_vehicle_ui_progressbar4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit2/ProgressBar2
@onready var constructor_vehicle_ui_progressbar5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit1/ProgressBar1
@onready var constructor_vehicle_ui_progressbar6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit2/ProgressBar2
@onready var constructor_vehicle_ui_progressbar7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit1/ProgressBar1
@onready var constructor_vehicle_ui_progressbar8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit2/ProgressBar2

@onready var constructor_vehicle_ui_ready_label1=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit1/ProgressBar1/ready_text#t1-tank
@onready var constructor_vehicle_ui_ready_label2=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit1/Unit2/ProgressBar2/ready_text
@onready var constructor_vehicle_ui_ready_label3=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit1/ProgressBar1/ready_text
@onready var constructor_vehicle_ui_ready_label4=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit2/Unit2/ProgressBar2/ready_text
@onready var constructor_vehicle_ui_ready_label5=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit1/ProgressBar1/ready_text
@onready var constructor_vehicle_ui_ready_label6=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit3/Unit2/ProgressBar2/ready_text
@onready var constructor_vehicle_ui_ready_label7=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit1/ProgressBar1/ready_text
@onready var constructor_vehicle_ui_ready_label8=$CanvasLayer/PanelContainer/MarginContainer/ScrollContainer_type_vehicle/VBoxContainer/HBoxContainer_unit4/Unit2/ProgressBar2/ready_text

func _on_t1_tank_gui_input(event: InputEvent) -> void:
	if mouse_on_ui==true:
		if event is InputEventMouseButton and event.pressed:
			match event.button_index:
				MOUSE_BUTTON_LEFT:
					if building_state==false:#玩家没在放建筑
						if use_building!=null:#确保玩家打开建筑
							if use_building.building_type=="constructor_vehicle":
								if use_building.t1_tank_pause==false:
									use_building.start_construct_t1_tank()
								else:
									use_building.t1_tank_pause=false
				MOUSE_BUTTON_RIGHT:
					if building_state==false:
						if use_building!=null:
							if use_building.building_type=="constructor_vehicle":
								if use_building.t1_tank_pause==true:
									use_building.stop_construct_t1_tank()
								else:
										use_building.t1_tank_pause=true


func t1_tank_ui_control():
	if use_building!=null:
		if use_building.building_type=="constructor_vehicle":
			constructor_vehicle_ui_progressbar1.value=use_building.t1_tank_progress_bar
			constructor_vehicle_ui_ready_label1.text=str(use_building.t1_tank_construction_num)
			if use_building.t1_tank_construction_num>0:
				constructor_vehicle_ui_ready_label1.visible=true
			else:
				constructor_vehicle_ui_ready_label1.visible=false

func _on_t1_tank_mouse_entered() -> void:
	pass # Replace with function body.

func _on_t1_tank_mouse_exited() -> void:
	pass # Replace with function body.

#-----------------------------------vehicle_type-------------------------------------
