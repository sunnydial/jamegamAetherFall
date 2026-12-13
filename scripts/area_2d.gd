extends Area2D
@export var scene_to_spawn: PackedScene

func _input_event(viewport,event,shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			summon_scene()

func summon_scene():
	var new_scene = scene_to_spawn.instantiate()
	get_tree().current_scene.add_child(new_scene)
	new_scene.global_position = global_position
		
