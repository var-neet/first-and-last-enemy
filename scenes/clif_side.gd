extends Node2D


func _process(delta):
	change_scenes()

func _on_cliffside_exitpoint_body_entered(body: Node2D):
	if body.has_method("player"):
		global.transition_scene = true

func _on_cliffside_exitpoint_body_exited(body: Node2D):
	if body.has_method("player"):
		global.transition_scene = false
		
func change_scenes():
	if global.transition_scene == true:
		if global.current_scene == "clif_side":
			print("does transition")
			get_tree().change_scene_to_file("res://scenes/world.tscn")
			global.finish_changescenes()
