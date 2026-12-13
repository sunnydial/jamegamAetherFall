extends Sprite2D

@export var row: int
@export var col: int
var color_id = 0
@onready var drop_zone = $Area2D/DropZone


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	drop_zone.drop_applied.connect(_on_drop_applied)


func _on_drop_applied(zone, dragged_area, plan):
	color_id = dragged_area.color_id
	
	get_tree().call_group("game_manager","play_drop_sound")
	get_tree().call_group("game_manager","check_grid")
	
