extends Button

@export var x_texture: Texture2D
@export var o_texture: Texture2D

var used := false


func _ready():
	pressed.connect(_on_pressed)


func _on_pressed():
	if used:
		return

	used = true
	disabled = true
	get_parent().register_move(self)
