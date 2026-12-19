extends Node2D
const  VELOCIDAD = 60
var direccion = 1

@onready var airon: AnimatedSprite2D = $airon
@onready var ray_cast_rigth: RayCast2D = $RayCastRigth
@onready var ray_cast_left: RayCast2D = $RayCastLeft


func _process(delta: float) -> void:
	if ray_cast_rigth.is_colliding():
		direccion = -1
		airon.flip_h = true
	if ray_cast_left.is_colliding():
		direccion = 1 
		airon.flip_h = false
		
	position.x += direccion * VELOCIDAD * delta
