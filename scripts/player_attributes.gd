extends Resource

# Spieler-Attribute (beeinflussen Physik)
var mass: float = 1.0
var acceleration: float = 400.0
var friction: float = 0.95
var hardness: float = 0.85
var arrow_speed: float = 400.0

func _init(p_mass: float = 1.0, p_acceleration: float = 400.0, 
	p_friction: float = 0.95, p_hardness: float = 0.85, 
	p_arrow_speed: float = 400.0) -> void:
	mass = clamp(p_mass, 0.5, 2.0)
	acceleration = p_acceleration
	friction = clamp(p_friction, 0.90, 0.99)
	hardness = clamp(p_hardness, 0.70, 1.0)
	arrow_speed = p_arrow_speed
