extends Control
var select_map_name=""
var select_map_players_num=0
var map1_path="res://maps/map1/map_1.tscn"
func _process(delta: float) -> void:
	select_map()

func select_map():
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_right/map_name.text=select_map_name
	if select_map_name=="map1":
		select_map_players_num=Map1Global.players_num


func game_start(fictions_list,players_list,colors_list,teams_list,positions_list):
	if select_map_name=="map1":
		Map1Global.fictions_list=fictions_list
		Map1Global.players_list=players_list
		Map1Global.colors_list=colors_list
		Map1Global.teams_list=teams_list
		Map1Global.positions_list=positions_list
		print(fictions_list,players_list,colors_list,teams_list,positions_list)
		get_tree().change_scene_to_file("res://maps/map1/map_1.tscn")

func _on_button_map_1_button_down() -> void:
	select_map_name="map1"
	if $MarginContainer.visible==false:
		if $MarginContainer_maps.visible==true:
			$MarginContainer.visible=true
			$MarginContainer_maps.visible=false


func _ready() -> void:
	factions_menu_team1_ready()
	players_menu_team1_ready()
	colors_menu_team1_ready()
	teams_menu_team1_ready()
	positions_menu_team1_ready()
	
	factions_menu_team2_ready()
	players_menu_team2_ready()
	colors_menu_team2_ready()
	teams_menu_team2_ready()
	positions_menu_team2_ready()
	
	
	factions_menu_team3_ready()
	players_menu_team3_ready()
	colors_menu_team3_ready()
	teams_menu_team3_ready()
	positions_menu_team3_ready()
	
	
	factions_menu_team4_ready()
	players_menu_team4_ready()
	colors_menu_team4_ready()
	teams_menu_team4_ready()
	positions_menu_team4_ready()
	
	
	factions_menu_team5_ready()
	players_menu_team5_ready()
	colors_menu_team5_ready()
	teams_menu_team5_ready()
	positions_menu_team5_ready()
	
	
	factions_menu_team6_ready()
	players_menu_team6_ready()
	colors_menu_team6_ready()
	teams_menu_team6_ready()
	positions_menu_team6_ready()
	
	factions_menu_team7_ready()
	players_menu_team7_ready()
	colors_menu_team7_ready()
	teams_menu_team7_ready()
	positions_menu_team7_ready()
	
	factions_menu_team8_ready()
	players_menu_team8_ready()
	colors_menu_team8_ready()
	teams_menu_team8_ready()
	positions_menu_team8_ready()

#team1
var team1_faction="Team1"
var team1_players="None"
var team1_colors=""
var team1_teams="1"
var team1_positions=""
func factions_menu_team1_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team1_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/factions_menu.text=team1_faction

func _on_team1_faction(id: int) -> void:
	if id==0:
		team1_faction="Team1"
	if id==1:
		team1_faction="Team2"
	if id==2:
		team1_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/factions_menu.text=team1_faction


func players_menu_team1_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team1_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/player_type_menu.text=team1_players

func _on_team1_players(id: int) -> void:
	if id==0:
		team1_players="User"
	if id==1:
		team1_players="Ai"
	if id==2:
		team1_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/player_type_menu.text=team1_players


func colors_menu_team1_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team1_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/color_menu.text=team1_colors

func _on_team1_colors(id: int) -> void:
	if id==0:
		team1_colors="blue"
	if id==1:
		team1_colors="red"
	if id==2:
		team1_colors="yellow"
	if id==3:
		team1_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/color_menu.text=team1_colors


func teams_menu_team1_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team1_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/team_menu.text=team1_teams

func _on_team1_teams(id: int) -> void:
	if id==0:
		team1_teams="1"
	if id==1:
		team1_teams="2"
	if id==2:
		team1_teams="3"
	if id==3:
		team1_teams="4"
	if id==4:
		team1_teams="5"
	if id==5:
		team1_teams="6"
	if id==6:
		team1_teams="7"
	if id==7:
		team1_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/team_menu.text=team1_teams


func positions_menu_team1_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team1_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/position_menu.text=team1_positions
func _on_team1_positions(id: int) -> void:
	if id==0:
		team1_positions="1"
	if id==1:
		team1_positions="2"
	if id==2:
		team1_positions="3"
	if id==3:
		team1_positions="4"
	if id==4:
		team1_positions="5"
	if id==5:
		team1_positions="6"
	if id==6:
		team1_positions="7"
	if id==7:
		team1_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/position_menu.text=team1_positions
#team1


#team2
var team2_faction="Team1"
var team2_players="None"
var team2_colors=""
var team2_teams="1"
var team2_positions=""
func factions_menu_team2_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team2_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/factions_menu.text=team2_faction

func _on_team2_faction(id: int) -> void:
	if id==0:
		team2_faction="Team1"
	if id==1:
		team2_faction="Team2"
	if id==2:
		team2_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/factions_menu.text=team2_faction


func players_menu_team2_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team2_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/player_type_menu.text=team2_players

func _on_team2_players(id: int) -> void:
	if id==0:
		team2_players="User"
	if id==1:
		team2_players="Ai"
	if id==2:
		team2_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/player_type_menu.text=team2_players


func colors_menu_team2_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team2_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/color_menu.text=team2_colors

func _on_team2_colors(id: int) -> void:
	if id==0:
		team2_colors="blue"
	if id==1:
		team2_colors="red"
	if id==2:
		team2_colors="yellow"
	if id==3:
		team2_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/color_menu.text=team2_colors


func teams_menu_team2_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team2_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/team_menu.text=team2_teams

func _on_team2_teams(id: int) -> void:
	if id==0:
		team2_teams="1"
	if id==1:
		team2_teams="2"
	if id==2:
		team2_teams="3"
	if id==3:
		team2_teams="4"
	if id==4:
		team2_teams="5"
	if id==5:
		team2_teams="6"
	if id==6:
		team2_teams="7"
	if id==7:
		team2_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/team_menu.text=team2_teams


func positions_menu_team2_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team2_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/position_menu.text=team2_positions
func _on_team2_positions(id: int) -> void:
	if id==0:
		team2_positions="1"
	if id==1:
		team2_positions="2"
	if id==2:
		team2_positions="3"
	if id==3:
		team2_positions="4"
	if id==4:
		team2_positions="5"
	if id==5:
		team2_positions="6"
	if id==6:
		team2_positions="7"
	if id==7:
		team2_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/position_menu.text=team2_positions
#team2


#team3
var team3_faction="Team1"
var team3_players="None"
var team3_colors=""
var team3_teams="1"
var team3_positions=""
func factions_menu_team3_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team3_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/factions_menu.text=team3_faction

func _on_team3_faction(id: int) -> void:
	if id==0:
		team3_faction="Team1"
	if id==1:
		team3_faction="Team2"
	if id==2:
		team3_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/factions_menu.text=team3_faction


func players_menu_team3_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team3_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/player_type_menu.text=team3_players

func _on_team3_players(id: int) -> void:
	if id==0:
		team3_players="User"
	if id==1:
		team3_players="Ai"
	if id==2:
		team3_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/player_type_menu.text=team3_players


func colors_menu_team3_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team3_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/color_menu.text=team3_colors

func _on_team3_colors(id: int) -> void:
	if id==0:
		team3_colors="blue"
	if id==1:
		team3_colors="red"
	if id==2:
		team3_colors="yellow"
	if id==3:
		team3_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/color_menu.text=team3_colors


func teams_menu_team3_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team3_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/team_menu.text=team3_teams

func _on_team3_teams(id: int) -> void:
	if id==0:
		team3_teams="1"
	if id==1:
		team3_teams="2"
	if id==2:
		team3_teams="3"
	if id==3:
		team3_teams="4"
	if id==4:
		team3_teams="5"
	if id==5:
		team3_teams="6"
	if id==6:
		team3_teams="7"
	if id==7:
		team3_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/team_menu.text=team3_teams


func positions_menu_team3_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team3_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/position_menu.text=team3_positions
func _on_team3_positions(id: int) -> void:
	if id==0:
		team3_positions="1"
	if id==1:
		team3_positions="2"
	if id==2:
		team3_positions="3"
	if id==3:
		team3_positions="4"
	if id==4:
		team3_positions="5"
	if id==5:
		team3_positions="6"
	if id==6:
		team3_positions="7"
	if id==7:
		team3_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/position_menu.text=team3_positions
#team3


#team4
var team4_faction="Team1"
var team4_players="None"
var team4_colors=""
var team4_teams="1"
var team4_positions=""
func factions_menu_team4_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team4_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/factions_menu.text=team4_faction

func _on_team4_faction(id: int) -> void:
	if id==0:
		team4_faction="Team1"
	if id==1:
		team4_faction="Team2"
	if id==2:
		team4_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/factions_menu.text=team4_faction


func players_menu_team4_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team4_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/player_type_menu.text=team4_players

func _on_team4_players(id: int) -> void:
	if id==0:
		team4_players="User"
	if id==1:
		team4_players="Ai"
	if id==2:
		team4_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/player_type_menu.text=team4_players


func colors_menu_team4_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team4_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/color_menu.text=team4_colors

func _on_team4_colors(id: int) -> void:
	if id==0:
		team4_colors="blue"
	if id==1:
		team4_colors="red"
	if id==2:
		team4_colors="yellow"
	if id==3:
		team4_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/color_menu.text=team4_colors


func teams_menu_team4_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team4_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/team_menu.text=team4_teams

func _on_team4_teams(id: int) -> void:
	if id==0:
		team4_teams="1"
	if id==1:
		team4_teams="2"
	if id==2:
		team4_teams="3"
	if id==3:
		team4_teams="4"
	if id==4:
		team4_teams="5"
	if id==5:
		team4_teams="6"
	if id==6:
		team4_teams="7"
	if id==7:
		team4_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/team_menu.text=team4_teams


func positions_menu_team4_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team4_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/position_menu.text=team4_positions
func _on_team4_positions(id: int) -> void:
	if id==0:
		team4_positions="1"
	if id==1:
		team4_positions="2"
	if id==2:
		team4_positions="3"
	if id==3:
		team4_positions="4"
	if id==4:
		team4_positions="5"
	if id==5:
		team4_positions="6"
	if id==6:
		team4_positions="7"
	if id==7:
		team4_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/position_menu.text=team4_positions
#team4


#team5
var team5_faction="Team1"
var team5_players="None"
var team5_colors=""
var team5_teams="1"
var team5_positions=""
func factions_menu_team5_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team5_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/factions_menu.text=team5_faction

func _on_team5_faction(id: int) -> void:
	if id==0:
		team5_faction="Team1"
	if id==1:
		team5_faction="Team2"
	if id==2:
		team5_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/factions_menu.text=team5_faction


func players_menu_team5_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team5_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/player_type_menu.text=team5_players

func _on_team5_players(id: int) -> void:
	if id==0:
		team5_players="User"
	if id==1:
		team5_players="Ai"
	if id==2:
		team5_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/player_type_menu.text=team5_players


func colors_menu_team5_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team5_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/color_menu.text=team5_colors

func _on_team5_colors(id: int) -> void:
	if id==0:
		team5_colors="blue"
	if id==1:
		team5_colors="red"
	if id==2:
		team5_colors="yellow"
	if id==3:
		team5_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/color_menu.text=team5_colors


func teams_menu_team5_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team5_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/team_menu.text=team5_teams

func _on_team5_teams(id: int) -> void:
	if id==0:
		team5_teams="1"
	if id==1:
		team5_teams="2"
	if id==2:
		team5_teams="3"
	if id==3:
		team5_teams="4"
	if id==4:
		team5_teams="5"
	if id==5:
		team5_teams="6"
	if id==6:
		team5_teams="7"
	if id==7:
		team5_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/team_menu.text=team5_teams


func positions_menu_team5_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team5_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/position_menu.text=team5_positions
func _on_team5_positions(id: int) -> void:
	if id==0:
		team5_positions="1"
	if id==1:
		team5_positions="2"
	if id==2:
		team5_positions="3"
	if id==3:
		team5_positions="4"
	if id==4:
		team5_positions="5"
	if id==5:
		team5_positions="6"
	if id==6:
		team5_positions="7"
	if id==7:
		team5_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/position_menu.text=team5_positions
#team5


#team6
var team6_faction="Team1"
var team6_players="None"
var team6_colors=""
var team6_teams="1"
var team6_positions=""
func factions_menu_team6_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team6_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/factions_menu.text=team6_faction

func _on_team6_faction(id: int) -> void:
	if id==0:
		team6_faction="Team1"
	if id==1:
		team6_faction="Team2"
	if id==2:
		team6_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/factions_menu.text=team6_faction


func players_menu_team6_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team6_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/player_type_menu.text=team6_players

func _on_team6_players(id: int) -> void:
	if id==0:
		team6_players="User"
	if id==1:
		team6_players="Ai"
	if id==2:
		team6_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/player_type_menu.text=team6_players


func colors_menu_team6_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team6_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/color_menu.text=team6_colors

func _on_team6_colors(id: int) -> void:
	if id==0:
		team6_colors="blue"
	if id==1:
		team6_colors="red"
	if id==2:
		team6_colors="yellow"
	if id==3:
		team6_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/color_menu.text=team6_colors


func teams_menu_team6_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team6_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/team_menu.text=team6_teams

func _on_team6_teams(id: int) -> void:
	if id==0:
		team6_teams="1"
	if id==1:
		team6_teams="2"
	if id==2:
		team6_teams="3"
	if id==3:
		team6_teams="4"
	if id==4:
		team6_teams="5"
	if id==5:
		team6_teams="6"
	if id==6:
		team6_teams="7"
	if id==7:
		team6_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/team_menu.text=team6_teams


func positions_menu_team6_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team6_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/position_menu.text=team6_positions
func _on_team6_positions(id: int) -> void:
	if id==0:
		team6_positions="1"
	if id==1:
		team6_positions="2"
	if id==2:
		team6_positions="3"
	if id==3:
		team6_positions="4"
	if id==4:
		team6_positions="5"
	if id==5:
		team6_positions="6"
	if id==6:
		team6_positions="7"
	if id==7:
		team6_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/position_menu.text=team6_positions
#team6


#team7
var team7_faction="Team1"
var team7_players="None"
var team7_colors=""
var team7_teams="1"
var team7_positions=""
func factions_menu_team7_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team7_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/factions_menu.text=team7_faction

func _on_team7_faction(id: int) -> void:
	if id==0:
		team7_faction="Team1"
	if id==1:
		team7_faction="Team2"
	if id==2:
		team7_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/factions_menu.text=team7_faction


func players_menu_team7_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team7_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/player_type_menu.text=team7_players

func _on_team7_players(id: int) -> void:
	if id==0:
		team7_players="User"
	if id==1:
		team7_players="Ai"
	if id==2:
		team7_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/player_type_menu.text=team7_players


func colors_menu_team7_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team7_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/color_menu.text=team7_colors

func _on_team7_colors(id: int) -> void:
	if id==0:
		team7_colors="blue"
	if id==1:
		team7_colors="red"
	if id==2:
		team7_colors="yellow"
	if id==3:
		team7_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/color_menu.text=team7_colors


func teams_menu_team7_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team7_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/team_menu.text=team7_teams

func _on_team7_teams(id: int) -> void:
	if id==0:
		team7_teams="1"
	if id==1:
		team7_teams="2"
	if id==2:
		team7_teams="3"
	if id==3:
		team7_teams="4"
	if id==4:
		team7_teams="5"
	if id==5:
		team7_teams="6"
	if id==6:
		team7_teams="7"
	if id==7:
		team7_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/team_menu.text=team7_teams


func positions_menu_team7_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team7_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/position_menu.text=team7_positions
func _on_team7_positions(id: int) -> void:
	if id==0:
		team7_positions="1"
	if id==1:
		team7_positions="2"
	if id==2:
		team7_positions="3"
	if id==3:
		team7_positions="4"
	if id==4:
		team7_positions="5"
	if id==5:
		team7_positions="6"
	if id==6:
		team7_positions="7"
	if id==7:
		team7_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/position_menu.text=team7_positions
#team7


#team8
var team8_faction="Team1"
var team8_players="None"
var team8_colors=""
var team8_teams="1"
var team8_positions=""
func factions_menu_team8_ready():
	var factions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/factions_menu.get_popup()
	factions_menu_popup.id_pressed.connect(_on_team8_faction)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/factions_menu.text=team8_faction

func _on_team8_faction(id: int) -> void:
	if id==0:
		team8_faction="Team1"
	if id==1:
		team8_faction="Team2"
	if id==2:
		team8_faction="Team3"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/factions_menu.text=team8_faction


func players_menu_team8_ready():
	var players_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/player_type_menu.get_popup()
	players_menu_popup.id_pressed.connect(_on_team8_players)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/player_type_menu.text=team8_players

func _on_team8_players(id: int) -> void:
	if id==0:
		team8_players="User"
	if id==1:
		team8_players="Ai"
	if id==2:
		team8_players="None"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/player_type_menu.text=team8_players


func colors_menu_team8_ready():
	var colors_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/color_menu.get_popup()
	colors_menu_popup.id_pressed.connect(_on_team8_colors)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/color_menu.text=team8_colors

func _on_team8_colors(id: int) -> void:
	if id==0:
		team8_colors="blue"
	if id==1:
		team8_colors="red"
	if id==2:
		team8_colors="yellow"
	if id==3:
		team8_colors="green"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/color_menu.text=team3_colors


func teams_menu_team8_ready():
	var teams_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/team_menu.get_popup()
	teams_menu_popup.id_pressed.connect(_on_team8_teams)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/team_menu.text=team8_teams

func _on_team8_teams(id: int) -> void:
	if id==0:
		team8_teams="1"
	if id==1:
		team8_teams="2"
	if id==2:
		team8_teams="3"
	if id==3:
		team8_teams="4"
	if id==4:
		team8_teams="5"
	if id==5:
		team8_teams="6"
	if id==6:
		team8_teams="7"
	if id==7:
		team8_teams="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/team_menu.text=team8_teams


func positions_menu_team8_ready():
	var positions_menu_popup: PopupMenu = $MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/position_menu.get_popup()
	positions_menu_popup.id_pressed.connect(_on_team8_positions)
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/position_menu.text=team8_positions
func _on_team8_positions(id: int) -> void:
	if id==0:
		team8_positions="1"
	if id==1:
		team8_positions="2"
	if id==2:
		team8_positions="3"
	if id==3:
		team8_positions="4"
	if id==4:
		team8_positions="5"
	if id==5:
		team8_positions="6"
	if id==6:
		team8_positions="7"
	if id==7:
		team8_positions="8"
	$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/position_menu.text=team8_positions
#team8


func _on_start_button_down() -> void:
	var has_user=false
	var error_alert=false
	if team1_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team2_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team3_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team4_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team5_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team6_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team7_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true
	if team8_players=="User":
		if has_user==false:
			has_user=true
		else:
			print("user just one!")
			error_alert=true

	if team1_players=="None":
		if team2_players=="None":
			if team3_players=="None":
				if team4_players=="None":
					if team5_players=="None":
						if team6_players=="None":
							if team7_players=="None":
								if team8_players=="None":
									print("need a player")
									error_alert=true

	if team1_players!="User":
		if team2_players!="User":
			if team3_players!="User":
				if team4_players!="User":
					if team5_players!="User":
						if team6_players!="User":
							if team7_players!="User":
								if team8_players!="User":
									print("need a user")
									error_alert=true

	if team1_positions==team2_positions:
		if team1_players!="None":
			if team2_players!="None":
				print("position can't the same")
				error_alert=true
	if team2_positions==team3_positions:
		if team2_players!="None":
			if team3_players!="None":
				print("position can't the same")
				error_alert=true
	if team3_positions==team4_positions:
		if team3_players!="None":
			if team4_players!="None":
				print("position can't the same")
				error_alert=true
	if team4_positions==team5_positions:
		if team4_players!="None":
			if team5_players!="None":
				print("position can't the same")
				error_alert=true
	if team5_positions==team6_positions:
		if team5_players!="None":
			if team6_players!="None":
				print("position can't the same")
				error_alert=true
	if team6_positions==team7_positions:
		if team6_players!="None":
			if team7_players!="None":
				print("position can't the same")
				error_alert=true
	if team7_positions==team8_positions:
		if team7_players!="None":
			if team8_players!="None":
				print("position can't the same")
				error_alert=true
	if select_map_name=="":
		print("need a map")
		error_alert=true
	
	if select_map_name!="":
		var players_list=[$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team1/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team2/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team3/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team4/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team5/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team6/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team7/player_type_menu,
		$MarginContainer/PanelContainer/HBoxContainer/VBoxContainer_left/team8/player_type_menu]
		var pli=0
		for pl in players_list:
			if pl.text!="None":
				pli+=1
				if pli>select_map_players_num:
					print("too many players")
					error_alert=true
					break
	
	if team1_players!="None":
		if team1_positions=="":
			print("need give position")
			error_alert=true
	if team2_players!="None":
		if team2_positions=="":
			print("need give position")
			error_alert=true
	if team3_players!="None":
		if team3_positions=="":
			print("need give position")
			error_alert=true
	if team4_players!="None":
		if team4_positions=="":
			print("need give position")
			error_alert=true
	if team5_players!="None":
		if team5_positions=="":
			print("need give position")
			error_alert=true
	if team6_players!="None":
		if team6_positions=="":
			print("need give position")
			error_alert=true
	if team7_players!="None":
		if team7_positions=="":
			print("need give position")
			error_alert=true
	if team8_players!="None":
		if team8_positions=="":
			print("need give position")
			error_alert=true
	
	if select_map_name!="":
		if int(team1_positions)>select_map_players_num&&team1_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team2_positions)>select_map_players_num&&team2_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team3_positions)>select_map_players_num&&team3_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team4_positions)>select_map_players_num&&team4_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team5_positions)>select_map_players_num&&team5_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team6_positions)>select_map_players_num&&team6_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team7_positions)>select_map_players_num&&team7_players!="None":
			print("position must be legal")
			error_alert=true
		if int(team8_positions)>select_map_players_num&&team8_players!="None":
			print("position must be legal")
			error_alert=true

	if error_alert==false:
		print("game start")
		var fictions_list=[team1_faction,team2_faction,team3_faction,team4_faction,team5_faction,team6_faction,team7_faction,team8_faction]
		var players_list=[team1_players,team2_players,team3_players,team4_players,team5_players,team6_players,team7_players,team8_players]
		var colors_list=[team1_colors,team2_colors,team3_colors,team4_colors,team5_colors,team6_colors,team7_colors,team8_colors]
		var teams_list=[team1_teams,team2_teams,team3_teams,team4_teams,team5_teams,team6_teams,team7_teams,team8_teams]
		var positions_list=[team1_positions,team2_positions,team3_positions,team4_positions,team5_positions,team6_positions,team7_positions,team8_positions]
		game_start(fictions_list,players_list,colors_list,teams_list,positions_list)

func _on_maps_button_down() -> void:
	if $MarginContainer.visible==true:
		if $MarginContainer_maps.visible==false:
			$MarginContainer.visible=false
			$MarginContainer_maps.visible=true


func _on_quit_button_maps_button_down() -> void:
	if $MarginContainer.visible==false:
		if $MarginContainer_maps.visible==true:
			$MarginContainer.visible=true
			$MarginContainer_maps.visible=false
