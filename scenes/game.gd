extends Node2D

#The Game
@onready var preview_cells = $PreviewGrid.get_children()
var colors = [1,2,3,4]
var target_grid = []
var time_left = 130.0
var timer_running = true

var block_textures = {
	1: preload("res://assets/Other/IMG_3287.PNG"),
	2: preload("res://assets/Other/IMG_3286.PNG"),
	3: preload("res://assets/Other/IMG_3285.PNG"),
	4: preload("res://assets/Other/IMG_3284.PNG")
}

func update_preview():
	var index = 0
	
	for row in range(4):
		for col in range(9):
			var color_id = target_grid[row][col]
			preview_cells[index].texture = block_textures[color_id]
			index +=1

func generate_target():
	target_grid.clear()
	
	for row in range (4):
		var new_row = []
		
		for col in range(9):
			new_row.append(colors.pick_random())
		target_grid.append(new_row)
		

func check_grid():
	
	var correct = true
	for cell in get_tree().get_nodes_in_group("grid_cells"):
		
		if cell.color_id != target_grid[cell.row][cell.col]:
			correct = false
			break
	if correct:
		timer_running = false
		$TimerLabel.text = "You did it!"
		get_tree().reload_current_scene()

func play_drop_sound():
	$DropSound.play()

func _ready() -> void:
	generate_target()
	update_preview()
	print(target_grid)

func _process(delta):
	if timer_running:
		time_left -= delta
		var minutes = int(time_left)/60
		var seconds = int(time_left)%60
		
		$TimerLabel.text = "%02d:%02d" % [minutes, seconds]
		
		if time_left <=0:
			timer_running = false
			game_over()
			
func game_over():
	get_tree().change_scene_to_file("res://scenes/death.tscn")
