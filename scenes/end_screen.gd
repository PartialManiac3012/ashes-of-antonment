extends Control

func _ready():
	# Label me text set karega
	$Label.text = "You sacrificed yourself for the greater good\nPress Enter to Restart"

func _input(event):
	if event.is_action_pressed("ui_accept"): # Enter key
		get_tree().change_scene_to_file("res://scenes/main.tscn")
