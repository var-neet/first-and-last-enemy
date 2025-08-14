extends Node

var player_current_attack = false

var current_scene = "world"
var transition_scene = false

var player_exit_cliffside_posx = 307
var player_exit_cliffside_posy = 37
var player_start_posx = 155
var player_start_posy = 167

var game_first_loadin = true

func finish_changescenes():
	if transition_scene == true:
		transition_scene = false
		if current_scene == "world":
			current_scene = "clif_side"
		else:
			current_scene = "world"
