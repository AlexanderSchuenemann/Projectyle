extends Node2D

func _ready():
	print("Projectyle Game Initialized")
	print("Game Version: 0.1.0")
	print("Screen Size: ", get_viewport().get_visible_rect().size)
	
	# Initialize game systems here
	_init_game()

func _init_game():
	# TODO: Initialize ball physics
	# TODO: Initialize paddle
	# TODO: Initialize level manager
	# TODO: Initialize score system
	print("Game systems initializing...")

func _process(delta):
	pass
