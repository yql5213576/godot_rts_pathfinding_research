extends Node2D
@onready var root_node=$".."

@onready var start_pos1_node=$"../NavigationRegion2D/buildings/start_pos1"
@onready var start_pos2_node=$"../NavigationRegion2D/buildings/start_pos2"

var one_pos=Vector2()
var two_pos=Vector2()

var player1_ready=false
var player2_ready=false

@onready var user_commander_node=$"../team1/commander_player"
func _ready() -> void:
	one_pos=start_pos1_node.global_position
	two_pos=start_pos2_node.global_position
	for list in range(0,Map1Global.players_list.size()):
		if Map1Global.players_list[list]=="User":
			print("user:",list)
			if Map1Global.fictions_list[list]=="Team1":
				print("my team1")
				if Map1Global.positions_list[list]=="1":
					if player1_ready==false:
						user_commander_node.position=one_pos
						player1_ready=true
						var team1_hq=preload("res://commander_player_Team1/player_units/Team1/building/hq_team_1_player.tscn")
						var t1hq=team1_hq.instantiate()
						t1hq.position=one_pos
						t1hq.completed_building=true
						t1hq.user_player=$"../team1/commander_player"
						$"../NavigationRegion2D/buildings".add_child(t1hq)
				if Map1Global.positions_list[list]=="2":
					if player2_ready==false:
						user_commander_node.position=two_pos
						player2_ready=true
						var team1_hq=preload("res://commander_player_Team1/player_units/Team1/building/hq_team_1_player.tscn")
						var t1hq=team1_hq.instantiate()
						t1hq.position=two_pos
						t1hq.completed_building=true
						t1hq.user_player=$"../team1/commander_player"
						$"../NavigationRegion2D/buildings".add_child(t1hq)
			if Map1Global.fictions_list[list]=="Team2":
				print("my team2")
			if Map1Global.fictions_list[list]=="Team3":
				print("my team3")
		if Map1Global.players_list[list]=="Ai":
			print("ai:",list)
	
	
	
	#Map1Global.fictions_list
	#Map1Global.players_list
	#Map1Global.colors_list
	#Map1Global.teams_list
	#Map1Global.positions_list
