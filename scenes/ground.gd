extends Node2D

@export var speed: float = 200.0
var ground_parts: Array = []

func _ready():
	ground_parts = get_children()

func _process(delta):
	for part in ground_parts:
		part.position.x -= speed * delta
		
		var width = part.texture.get_size().x * part.scale.x
		if part.position.x < -width:
			# sabse rightmost ground dhundho
			var rightmost = ground_parts[0]
			for g in ground_parts:
				if g.position.x > rightmost.position.x:
					rightmost = g
			part.position.x = rightmost.position.x + width
