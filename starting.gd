extends Node2D

var dialogues = [
	["", "The universe is falling apart..."],
	["", "Everything is in chaos."],
	["", "You must stitch the fabric of this world together!"],
	["", "You must bring back universal equilibrium"],
	["", "Hero! Do not rest. Do not let her win"],
	["", "[Drag the boxes into their respective places to win. Click to continue]"],
]

var current_dialogue = 0

var letter_index = 0
var typing_speed = 0.04
var typing_timer = 0.0
var typing = false


func _ready():
	show_dialogue()


func _process(delta):
	if typing:
		typing_timer += delta

		if typing_timer >= typing_speed:
			typing_timer = 0.0
			letter_index += 1

			var current_line = dialogues[current_dialogue][1]

			$DialogueBox/DialogueText.text = current_line.substr(0, letter_index)

			if letter_index >= current_line.length():
				typing = false


func show_dialogue():
	var current_line = dialogues[current_dialogue]

	$DialogueBox/CharacterName.text = current_line[0]
	$DialogueBox/DialogueText.text = ""

	letter_index = 0
	typing_timer = 0.0
	typing = true


func _input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:

			if typing:
				var current_line = dialogues[current_dialogue][1]
				$DialogueBox/DialogueText.text = current_line
				typing = false

			else:
				current_dialogue += 1

				if current_dialogue < dialogues.size():
					show_dialogue()
				else:
					end_cutscene()


func end_cutscene():
	get_tree().change_scene_to_file("res://scenes/game.tscn")
